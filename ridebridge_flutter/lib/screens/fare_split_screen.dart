import 'package:flutter/material.dart';
import 'package:ridebridge_client/ridebridge_client.dart';

import '../client.dart';
import '../utils/geo.dart';
import '../widgets/upi_pay_button.dart';

/// Fare split for a real matched pair.
///
/// Distances come from the two rides' coordinates (Haversine pickup → drop).
/// The total is always exactly fuel + toll: shared fuel and shared toll are
/// halved, solo segments are paid by whoever travels them, and the detour
/// driven to collect the passenger is real fuel paid by the passenger. No
/// surge, no waiting fee, no platform cut.
class FareSplitScreen extends StatefulWidget {
  final Ride myRide; // the signed-in user's ride
  final Ride partnerRide; // the matched partner's ride
  final String partnerName;
  final String? partnerUpiId;

  const FareSplitScreen({
    super.key,
    required this.myRide,
    required this.partnerRide,
    required this.partnerName,
    this.partnerUpiId,
  });

  @override
  State<FareSplitScreen> createState() => _FareSplitScreenState();
}

class _FareSplitScreenState extends State<FareSplitScreen> {
  late final TextEditingController _fuelPriceController;
  late final TextEditingController _mileageController;
  late final TextEditingController _tollController;
  late final TextEditingController _upiController;

  // Segment geometry, computed once from real ride coordinates.
  late final Ride _driverRide;
  late final Ride _passengerRide;
  late final double _driverRouteKm;
  late final double _passengerRouteKm;
  late final double _sharedKm;
  late final double _detourKm;

  late _FareData _fare;
  bool _iAmDriver = false;

  @override
  void initState() {
    super.initState();

    _iAmDriver = widget.myRide.role == 'driver';
    _driverRide = _iAmDriver ? widget.myRide : widget.partnerRide;
    _passengerRide = _iAmDriver ? widget.partnerRide : widget.myRide;

    _driverRouteKm = routeKm(_driverRide);
    _passengerRouteKm = routeKm(_passengerRide);
    _sharedKm = _driverRouteKm < _passengerRouteKm
        ? _driverRouteKm
        : _passengerRouteKm;
    _detourKm = pickupDetourKm(_driverRide, _passengerRide);

    _fuelPriceController = TextEditingController(text: '103');
    _mileageController = TextEditingController(text: '15');
    _tollController = TextEditingController(text: '0');
    _upiController = TextEditingController();

    // Pre-fill the payee: the passenger always pays the driver's UPI id.
    _upiController.text = (_iAmDriver ? '' : (widget.partnerUpiId ?? ''));
    if (_iAmDriver) _loadMyUpiId();

    _fare = _compute();

    for (final c in [
      _fuelPriceController,
      _mileageController,
      _tollController,
    ]) {
      c.addListener(_recompute);
    }
  }

  @override
  void dispose() {
    _fuelPriceController.dispose();
    _mileageController.dispose();
    _tollController.dispose();
    _upiController.dispose();
    super.dispose();
  }

  Future<void> _loadMyUpiId() async {
    try {
      final profile = await client.user.getMyProfile();
      if (profile?.upiId?.isNotEmpty == true && mounted) {
        setState(() => _upiController.text = profile!.upiId!);
      }
    } catch (_) {
      // Offline demo: the field stays editable by hand.
    }
  }

  void _recompute() {
    if (!mounted) return;
    setState(() => _fare = _compute());
  }

  double _read(TextEditingController c, double fallback) {
    final v = double.tryParse(c.text.trim());
    return (v == null || v <= 0) ? fallback : v;
  }

  _FareData _compute() {
    final fuelPrice = _read(_fuelPriceController, 103);
    final mileage = _read(_mileageController, 15);
    final toll = double.tryParse(_tollController.text.trim()) ?? 0.0;

    final costPerKm = fuelPrice / mileage;

    final sharedKm = _sharedKm;
    final soloDriverKm = (_driverRouteKm - sharedKm).clamp(
      0.0,
      double.infinity,
    );
    final soloPassengerKm = (_passengerRouteKm - sharedKm).clamp(
      0.0,
      double.infinity,
    );

    final sharedFuel = sharedKm * costPerKm;
    final soloDriverFuel = soloDriverKm * costPerKm;
    final soloPassengerFuel = soloPassengerKm * costPerKm;
    final detourCost = _detourKm * costPerKm; // passenger caused the detour

    final fuelCostTotal =
        sharedFuel + soloDriverFuel + soloPassengerFuel + detourCost;

    final sharedTollRatio = _driverRouteKm > 0
        ? sharedKm / _driverRouteKm
        : 0.5;
    final sharedToll = toll * sharedTollRatio;
    final soloTollDriver = toll * (1 - sharedTollRatio);

    final shareDriver =
        (sharedFuel / 2) + soloDriverFuel + (sharedToll / 2) + soloTollDriver;
    final sharePassenger =
        (sharedFuel / 2) + soloPassengerFuel + (sharedToll / 2) + detourCost;

    final total = shareDriver + sharePassenger;

    return _FareData(
      shareDriver: shareDriver,
      sharePassenger: sharePassenger,
      totalCost: total,
      fuelCostTotal: fuelCostTotal,
      tollTotal: toll.clamp(0.0, double.infinity),
      sharedKm: sharedKm,
      soloDriverKm: soloDriverKm,
      soloPassengerKm: soloPassengerKm,
      sharedFuel: sharedFuel,
      soloDriverFuel: soloDriverFuel,
      soloPassengerFuel: soloPassengerFuel,
      detourCost: detourCost,
      sharedToll: sharedToll,
      soloTollDriver: soloTollDriver,
      costCapHolds:
          (fuelCostTotal + toll.clamp(0.0, double.infinity) - total).abs() <
          0.01,
    );
  }

  @override
  Widget build(BuildContext context) {
    final f = _fare;
    final partnerFirst = widget.partnerName.split(' ')[0];
    final myShare = _iAmDriver ? f.shareDriver : f.sharePassenger;
    final passengerShare = f.sharePassenger;

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Fare Split',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: _NoProfitBadge(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Partner card
            _PartnerCard(
              name: widget.partnerName,
              pickup: widget.partnerRide.pickupAddress,
              drop: widget.partnerRide.dropAddress,
            ),
            const SizedBox(height: 16),

            // Cost inputs — riders can correct them before paying
            _CostInputs(
              fuelPriceController: _fuelPriceController,
              mileageController: _mileageController,
              tollController: _tollController,
            ),
            const SizedBox(height: 16),

            // Route diagram
            _RouteDiagram(
              totalKmDriver: _driverRouteKm,
              totalKmPassenger: _passengerRouteKm,
              sharedKm: f.sharedKm,
              detourKm: _detourKm,
              driverName: _iAmDriver ? 'You' : partnerFirst,
              passengerName: _iAmDriver ? partnerFirst : 'You',
            ),
            const SizedBox(height: 16),

            // Cost-cap verification
            _CostCapCard(
              fuelCost: f.fuelCostTotal,
              toll: f.tollTotal,
              total: f.totalCost,
            ),
            const SizedBox(height: 16),

            // Your breakdown
            _BreakdownCard(
              title: 'Your Share',
              color: const Color(0xFF00C896),
              total: myShare,
              items: [
                _Item(
                  '⛽ Shared fuel (${f.sharedKm.toStringAsFixed(1)}km ÷ 2)',
                  f.sharedFuel / 2,
                  'You split with $partnerFirst',
                ),
                if (_iAmDriver && f.soloDriverFuel > 0)
                  _Item(
                    '⛽ Your solo fuel (${f.soloDriverKm.toStringAsFixed(1)}km)',
                    f.soloDriverFuel,
                    'You drive on alone after dropoff',
                  ),
                if (!_iAmDriver && f.soloPassengerFuel > 0)
                  _Item(
                    '⛽ Your solo fuel (${f.soloPassengerKm.toStringAsFixed(1)}km)',
                    f.soloPassengerFuel,
                    'You travel alone for part of the route',
                  ),
                _Item('🛣️ Shared toll ÷ 2', f.sharedToll / 2, 'Split equally'),
                if (_iAmDriver && f.soloTollDriver > 0)
                  _Item('🛣️ Solo toll', f.soloTollDriver, 'Your solo segment'),
                if (!_iAmDriver && f.detourCost > 0)
                  _Item(
                    '↩️ Detour fuel (${_detourKm.toStringAsFixed(1)}km)',
                    f.detourCost,
                    'You asked to be collected en route',
                  ),
              ],
            ),
            const SizedBox(height: 12),

            // Partner breakdown
            _BreakdownCard(
              title: "$partnerFirst's Share",
              color: const Color(0xFF90CAF9),
              total: _iAmDriver ? f.sharePassenger : f.shareDriver,
              items: [
                _Item(
                  '⛽ Shared fuel (${f.sharedKm.toStringAsFixed(1)}km ÷ 2)',
                  f.sharedFuel / 2,
                  'Split with you',
                ),
                if (_iAmDriver && f.detourCost > 0)
                  _Item(
                    '↩️ Detour fuel (${_detourKm.toStringAsFixed(1)}km)',
                    f.detourCost,
                    '$partnerFirst caused the detour',
                  ),
                if (!_iAmDriver && f.soloDriverFuel > 0)
                  _Item(
                    '⛽ Solo fuel (${f.soloDriverKm.toStringAsFixed(1)}km)',
                    f.soloDriverFuel,
                    'Drives on alone after dropoff',
                  ),
                if (_iAmDriver && f.soloPassengerFuel > 0)
                  _Item(
                    '⛽ Solo fuel (${f.soloPassengerKm.toStringAsFixed(1)}km)',
                    f.soloPassengerFuel,
                    'Travels alone for part of the route',
                  ),
                _Item('🛣️ Shared toll ÷ 2', f.sharedToll / 2, 'Split equally'),
                if (!_iAmDriver && f.soloTollDriver > 0)
                  _Item(
                    '🛣️ Solo toll',
                    f.soloTollDriver,
                    'Driver\'s solo segment',
                  ),
              ],
            ),
            const SizedBox(height: 16),

            // Summary cards
            Row(
              children: [
                _ShareSummaryCard(
                  label: 'You pay',
                  amount: myShare,
                  km: _iAmDriver ? _driverRouteKm : _passengerRouteKm,
                  color: const Color(0xFF00C896),
                ),
                const SizedBox(width: 12),
                _ShareSummaryCard(
                  label: '$partnerFirst pays',
                  amount: _iAmDriver ? f.sharePassenger : f.shareDriver,
                  km: _iAmDriver ? _passengerRouteKm : _driverRouteKm,
                  color: const Color(0xFF90CAF9),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // UPI input
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Driver\'s UPI ID (payee)',
                style: TextStyle(color: Colors.white54, fontSize: 13),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _upiController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'e.g. arjun@upi',
                hintStyle: const TextStyle(color: Colors.white38),
                prefixIcon: const Icon(
                  Icons.account_balance_wallet,
                  color: Color(0xFF00C896),
                ),
                filled: true,
                fillColor: const Color(0xFF1A2A3A),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFF00C896),
                    width: 1.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            UpiPayButton(
              upiId: _upiController.text,
              payeeName: _iAmDriver
                  ? 'RideBridge fare from $partnerFirst'
                  : widget.partnerName,
              amount: passengerShare,
              collectMode: _iAmDriver,
            ),
          ],
        ),
      ),
    );
  }
}

// Data class
class _FareData {
  final double shareDriver, sharePassenger, totalCost;
  final double fuelCostTotal, tollTotal;
  final double sharedFuel, soloDriverFuel, soloPassengerFuel;
  final double detourCost;
  final double sharedToll, soloTollDriver;
  final double sharedKm, soloDriverKm, soloPassengerKm;
  final bool costCapHolds;

  const _FareData({
    required this.shareDriver,
    required this.sharePassenger,
    required this.totalCost,
    required this.fuelCostTotal,
    required this.tollTotal,
    required this.sharedFuel,
    required this.soloDriverFuel,
    required this.soloPassengerFuel,
    required this.detourCost,
    required this.sharedToll,
    required this.soloTollDriver,
    required this.sharedKm,
    required this.soloDriverKm,
    required this.soloPassengerKm,
    required this.costCapHolds,
  });
}

class _Item {
  final String label, subtitle;
  final double amount;
  const _Item(this.label, this.amount, this.subtitle);
}

// Widgets
class _NoProfitBadge extends StatelessWidget {
  const _NoProfitBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF00C896).withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF00C896).withOpacity(0.5)),
      ),
      child: const Text(
        'No profit: total = fuel + toll',
        style: TextStyle(
          color: Color(0xFF00C896),
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _CostInputs extends StatelessWidget {
  final TextEditingController fuelPriceController;
  final TextEditingController mileageController;
  final TextEditingController tollController;

  const _CostInputs({
    required this.fuelPriceController,
    required this.mileageController,
    required this.tollController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Trip cost inputs',
            style: TextStyle(
              color: Colors.white54,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _CostField(
                  label: 'Fuel ₹/L',
                  controller: fuelPriceController,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _CostField(
                  label: 'Mileage km/L',
                  controller: mileageController,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _CostField(label: 'Toll ₹', controller: tollController),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CostField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  const _CostField({required this.label, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white38, fontSize: 11),
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 44,
          child: TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFF0D1B2A),
              contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CostCapCard extends StatelessWidget {
  final double fuelCost;
  final double toll;
  final double total;
  const _CostCapCard({
    required this.fuelCost,
    required this.toll,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final holds = (fuelCost + toll - total).abs() < 0.01;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: holds
              ? const Color(0xFF00C896).withOpacity(0.5)
              : Colors.redAccent.withOpacity(0.5),
        ),
      ),
      child: Row(
        children: [
          Icon(
            holds ? Icons.verified : Icons.error_outline,
            color: holds ? const Color(0xFF00C896) : Colors.redAccent,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  holds ? 'Cost cap verified' : 'Cost cap check failed',
                  style: TextStyle(
                    color: holds ? const Color(0xFF00C896) : Colors.redAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '₹${fuelCost.toStringAsFixed(0)} fuel + ₹${toll.toStringAsFixed(0)} toll = ₹${total.toStringAsFixed(0)} total',
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PartnerCard extends StatelessWidget {
  final String name;
  final String pickup;
  final String drop;
  const _PartnerCard({
    required this.name,
    required this.pickup,
    required this.drop,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Color(0xFF00C896),
            child: Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  '$pickup → $drop',
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 12,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFF00C896).withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Matched ✓',
              style: TextStyle(color: Color(0xFF00C896), fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _RouteDiagram extends StatelessWidget {
  final double totalKmDriver, totalKmPassenger, sharedKm, detourKm;
  final String driverName, passengerName;
  const _RouteDiagram({
    required this.totalKmDriver,
    required this.totalKmPassenger,
    required this.sharedKm,
    required this.detourKm,
    required this.driverName,
    required this.passengerName,
  });

  @override
  Widget build(BuildContext context) {
    final sharedRatio = (sharedKm / (totalKmDriver > 0 ? totalKmDriver : 1))
        .clamp(0.0, 1.0);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Route Overview',
            style: TextStyle(
              color: Colors.white54,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            driverName,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                flex: (sharedRatio * 100).toInt().clamp(1, 100),
                child: Container(
                  height: 12,
                  decoration: const BoxDecoration(
                    color: Color(0xFF00C896),
                    borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(6),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: ((1 - sharedRatio) * 100).toInt().clamp(1, 100),
                child: Container(
                  height: 12,
                  decoration: BoxDecoration(
                    color: const Color(0xFF00C896).withOpacity(0.3),
                    borderRadius: const BorderRadius.horizontal(
                      right: Radius.circular(6),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            passengerName,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                flex: (sharedRatio * 100).toInt().clamp(1, 100),
                child: Container(
                  height: 12,
                  decoration: const BoxDecoration(
                    color: Color(0xFF90CAF9),
                    borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(6),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: ((1 - sharedRatio) * 100).toInt().clamp(1, 100),
                child: Container(height: 12, color: Colors.transparent),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.people, color: Color(0xFF00C896), size: 13),
              const SizedBox(width: 4),
              Text(
                '${sharedKm.toStringAsFixed(1)}km shared',
                style: const TextStyle(color: Color(0xFF00C896), fontSize: 12),
              ),
              if (detourKm > 0.05) ...[
                const SizedBox(width: 12),
                const Icon(Icons.alt_route, color: Colors.orange, size: 13),
                const SizedBox(width: 4),
                Text(
                  '${detourKm.toStringAsFixed(1)}km detour',
                  style: const TextStyle(color: Colors.orange, fontSize: 12),
                ),
              ],
              const Spacer(),
              Text(
                '${totalKmDriver.toStringAsFixed(1)}km / ${totalKmPassenger.toStringAsFixed(1)}km routes',
                style: const TextStyle(color: Colors.white38, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BreakdownCard extends StatefulWidget {
  final String title;
  final Color color;
  final double total;
  final List<_Item> items;
  const _BreakdownCard({
    required this.title,
    required this.color,
    required this.total,
    required this.items,
  });

  @override
  State<_BreakdownCard> createState() => _BreakdownCardState();
}

class _BreakdownCardState extends State<_BreakdownCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: widget.color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Row(
              children: [
                Text(
                  widget.title,
                  style: TextStyle(
                    color: widget.color,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const Spacer(),
                Text(
                  '₹${widget.total.toStringAsFixed(0)}',
                  style: TextStyle(
                    color: widget.color,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  _expanded ? Icons.expand_less : Icons.expand_more,
                  color: widget.color,
                  size: 20,
                ),
              ],
            ),
          ),
          if (_expanded) ...[
            const Divider(color: Colors.white12, height: 20),
            ...widget.items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.label,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            item.subtitle,
                            style: const TextStyle(
                              color: Colors.white38,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '₹${item.amount.toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ShareSummaryCard extends StatelessWidget {
  final String label;
  final double amount, km;
  final Color color;
  const _ShareSummaryCard({
    required this.label,
    required this.amount,
    required this.km,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '₹${amount.toStringAsFixed(0)}',
              style: TextStyle(
                color: color,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '${km.toStringAsFixed(1)} km route',
              style: const TextStyle(color: Colors.white38, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}
