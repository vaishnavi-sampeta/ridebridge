import 'package:flutter/material.dart';
import '../client.dart';
import '../utils/geo.dart';
import '../utils/user_prefs.dart';
import 'driver_waiting_screen.dart';

class PostRideScreen extends StatefulWidget {
  const PostRideScreen({super.key});

  @override
  State<PostRideScreen> createState() => _PostRideScreenState();
}

class _PostRideScreenState extends State<PostRideScreen> {
  final _formKey = GlobalKey<FormState>();

  final _pickupController = TextEditingController();
  final _dropController = TextEditingController();
  String _rideType = 'car';
  int _availableSeats = 2;
  DateTime _departureTime = DateTime.now().add(const Duration(hours: 1));
  int _flexMinutes = 15;
  bool _isRecurring = false;
  bool _autoPost = false; // Feature 7: auto-post toggle
  final Map<String, bool> _days = {
    'Mon': false,
    'Tue': false,
    'Wed': false,
    'Thu': false,
    'Fri': false,
  };
  bool _isLoading = false;

  // Feature 8: Preset locations — metro stations (🚇) double as shared
  // last-mile drop points for pooling.
  static const _presetLocations = presetLocations;
  static const _fallbackPickup = PresetLocation(
    'BVRIT Hyderabad',
    17.5222,
    78.2687,
  );
  static const _fallbackDrop = PresetLocation(
    'Hitech City Metro',
    17.4489,
    78.3755,
    isMetro: true,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Post Your Ride',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionLabel('Pickup Location'),
              _PresetDropdown(
                controller: _pickupController,
                hint: 'Select or type pickup',
                icon: Icons.location_on,
                iconColor: const Color(0xFF00C896),
                presets: _presetLocations,
                validator: (v) => v!.isEmpty ? 'Enter pickup' : null,
              ),
              const SizedBox(height: 16),

              _SectionLabel('Drop Location'),
              _PresetDropdown(
                controller: _dropController,
                hint: 'Select or type drop',
                icon: Icons.location_on,
                iconColor: Colors.redAccent,
                presets: _presetLocations,
                validator: (v) => v!.isEmpty ? 'Enter drop' : null,
              ),
              const SizedBox(height: 20),

              _SectionLabel('Ride Type'),
              Row(
                children: [
                  _RideTypeChip(
                    label: 'Car',
                    icon: Icons.directions_car,
                    selected: _rideType == 'car',
                    onTap: () => setState(() => _rideType = 'car'),
                  ),
                  const SizedBox(width: 12),
                  _RideTypeChip(
                    label: 'Bike',
                    icon: Icons.two_wheeler,
                    selected: _rideType == 'bike',
                    onTap: () => setState(() => _rideType = 'bike'),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              _SectionLabel('Available Seats: $_availableSeats'),
              Row(
                children: [
                  const Icon(
                    Icons.event_seat,
                    color: Color(0xFF00C896),
                    size: 20,
                  ),
                  Expanded(
                    child: Slider(
                      value: _availableSeats.toDouble(),
                      min: 1,
                      max: 6,
                      divisions: 5,
                      activeColor: const Color(0xFF00C896),
                      inactiveColor: const Color(0xFF1A2A3A),
                      label: '$_availableSeats seats',
                      onChanged: (v) =>
                          setState(() => _availableSeats = v.toInt()),
                    ),
                  ),
                  Text(
                    '$_availableSeats',
                    style: const TextStyle(
                      color: Color(0xFF00C896),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              _SectionLabel('Departure Time'),
              GestureDetector(
                onTap: _pickTime,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A2A3A),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.access_time, color: Color(0xFF00C896)),
                      const SizedBox(width: 12),
                      Text(
                        '${_departureTime.hour.toString().padLeft(2, '0')}:${_departureTime.minute.toString().padLeft(2, '0')}  •  ${_departureTime.day}/${_departureTime.month}/${_departureTime.year}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              _SectionLabel('Flexibility Window: $_flexMinutes min'),
              Slider(
                value: _flexMinutes.toDouble(),
                min: 0,
                max: 60,
                divisions: 12,
                activeColor: const Color(0xFF00C896),
                inactiveColor: const Color(0xFF1A2A3A),
                label: '$_flexMinutes min',
                onChanged: (v) => setState(() => _flexMinutes = v.toInt()),
              ),
              const SizedBox(height: 8),

              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Recurring daily commute',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                  Switch(
                    value: _isRecurring,
                    activeColor: const Color(0xFF00C896),
                    onChanged: (v) => setState(() => _isRecurring = v),
                  ),
                ],
              ),

              if (_isRecurring) ...[
                const SizedBox(height: 8),
                _SectionLabel('Select Days'),
                Wrap(
                  spacing: 8,
                  children: _days.keys.map((day) {
                    return FilterChip(
                      label: Text(day),
                      selected: _days[day]!,
                      selectedColor: const Color(0xFF00C896).withOpacity(0.3),
                      checkmarkColor: const Color(0xFF00C896),
                      labelStyle: TextStyle(
                        color: _days[day]!
                            ? const Color(0xFF00C896)
                            : Colors.white54,
                      ),
                      backgroundColor: const Color(0xFF1A2A3A),
                      onSelected: (v) => setState(() => _days[day] = v),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                // Feature 7: Auto-post toggle
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A2A3A),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _autoPost
                          ? const Color(0xFF00C896).withOpacity(0.5)
                          : Colors.transparent,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.autorenew,
                        color: Color(0xFF00C896),
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Auto-post every week',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Automatically repost this ride on selected days',
                              style: TextStyle(
                                color: Colors.white38,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: _autoPost,
                        activeColor: const Color(0xFF00C896),
                        onChanged: (v) => setState(() => _autoPost = v),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00C896),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: _isLoading ? null : _submit,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          'Post Ride →',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_departureTime),
      builder: (context, child) => Theme(
        data: ThemeData.dark(),
        child: child!,
      ),
    );
    if (time != null) {
      setState(() {
        _departureTime = DateTime(
          _departureTime.year,
          _departureTime.month,
          _departureTime.day,
          time.hour,
          time.minute,
        );
      });
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      final userId = await UserPrefs.getUserId();
      if (userId == null) {
        // Not registered yet — shouldn't happen but guard anyway
        setState(() => _isLoading = false);
        return;
      }

      final pickup = presetFor(
        _pickupController.text,
        fallback: _fallbackPickup,
      );
      final drop = presetFor(_dropController.text, fallback: _fallbackDrop);

      final ride = await client.guest.postRideAsUser(
        userId: userId,
        pickupLat: pickup.lat,
        pickupLng: pickup.lng,
        pickupAddress: _pickupController.text,
        dropLat: drop.lat,
        dropLng: drop.lng,
        dropAddress: _dropController.text,
        rideType: _rideType,
        availableSeats: _availableSeats,
        departureTime: _departureTime,
        flexMinutes: _flexMinutes,
        isRecurring: _isRecurring,
        recurringDays: _isRecurring
            ? _days.entries
                  .where((e) => e.value)
                  .map((e) => e.key.toLowerCase())
                  .join(',')
            : null,
      );

      setState(() => _isLoading = false);
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => DriverWaitingScreen(postedRide: ride),
          ),
        );
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not post ride: $e'),
            backgroundColor: const Color(0xFF1A2A3A),
          ),
        );
      }
    }
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: const TextStyle(
        color: Colors.white54,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      ),
    ),
  );
}

// Driver / Passenger toggle tab
class _RoleTab extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _RoleTab({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF00C896) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: selected ? Colors.white : Colors.white38,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: selected ? Colors.white : Colors.white38,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RideTypeChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _RideTypeChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF00C896).withOpacity(0.15)
              : const Color(0xFF1A2A3A),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? const Color(0xFF00C896) : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: selected ? const Color(0xFF00C896) : Colors.white54,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: selected ? const Color(0xFF00C896) : Colors.white54,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Feature 8: Preset locations dropdown
class _PresetDropdown extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final Color iconColor;
  final List<PresetLocation> presets;
  final String? Function(String?) validator;

  const _PresetDropdown({
    required this.controller,
    required this.hint,
    required this.icon,
    required this.iconColor,
    required this.presets,
    required this.validator,
  });

  @override
  State<_PresetDropdown> createState() => _PresetDropdownState();
}

class _PresetDropdownState extends State<_PresetDropdown> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: widget.controller,
          style: const TextStyle(color: Colors.white),
          validator: widget.validator,
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: const TextStyle(color: Colors.white38),
            prefixIcon: Icon(widget.icon, color: widget.iconColor),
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
        const SizedBox(height: 4),
        const Text(
          '🚇 marks metro stations — dropping at the same station pools last-mile rides',
          style: TextStyle(color: Colors.white38, fontSize: 11),
        ),
        const SizedBox(height: 6),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: widget.presets.map((loc) {
              final selected = widget.controller.text == loc.name;
              return GestureDetector(
                onTap: () {
                  setState(() => widget.controller.text = loc.name);
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? widget.iconColor.withOpacity(0.2)
                        : const Color(0xFF1A2A3A),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: selected ? widget.iconColor : Colors.transparent,
                    ),
                  ),
                  child: Text(
                    loc.isMetro ? '🚇 ${loc.name}' : loc.name,
                    style: TextStyle(
                      color: selected ? widget.iconColor : Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
