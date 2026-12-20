import 'package:flutter/material.dart';

/// A card that shows all pre-filled demo details for one persona.
/// Tapping the card or the "Fill" button populates the form fields.
class DemoPersonaCard extends StatefulWidget {
  final String role; // 'driver' or 'passenger'
  final String name;
  final String phone;

  /// All the extra key/value pairs shown below the header.
  final List<_Field> fields;

  final VoidCallback onFill;

  const DemoPersonaCard({
    super.key,
    required this.role,
    required this.name,
    required this.phone,
    required this.fields,
    required this.onFill,
  });

  @override
  State<DemoPersonaCard> createState() => _DemoPersonaCardState();
}

class _DemoPersonaCardState extends State<DemoPersonaCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final isDriver = widget.role == 'driver';
    final accent = isDriver ? const Color(0xFF00C896) : const Color(0xFF4A90E2);
    final roleLabel = isDriver ? '🚗 Driver' : '🧑 Passenger';
    final avatar = isDriver ? Icons.drive_eta : Icons.person;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accent.withOpacity(0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── Header row (always visible) ───────────────────────────────
          InkWell(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: accent.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(avatar, color: accent, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: accent.withOpacity(0.18),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                roleLabel,
                                style: TextStyle(
                                  color: accent,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '+91 ${widget.phone}',
                              style: const TextStyle(
                                color: Colors.white54,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    _expanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: Colors.white38,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),

          // ── Expanded detail section ───────────────────────────────────
          if (_expanded) ...[
            Divider(
              height: 1,
              thickness: 1,
              color: accent.withOpacity(0.18),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.fields
                    .map((f) => _DetailRow(field: f, accent: accent))
                    .toList(),
              ),
            ),
          ],

          // ── Fill button (always visible) ─────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
            child: SizedBox(
              height: 42,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: accent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                onPressed: widget.onFill,
                icon: const Icon(Icons.auto_fix_high, size: 16),
                label: const Text(
                  'Fill my details',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final _Field field;
  final Color accent;
  const _DetailRow({required this.field, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(field.icon, color: accent, size: 14),
          const SizedBox(width: 6),
          Expanded(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '${field.label}: ',
                    style: const TextStyle(
                      color: Colors.white38,
                      fontSize: 12,
                    ),
                  ),
                  TextSpan(
                    text: field.value,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A single key-value pair in the detail section.
class _Field {
  final IconData icon;
  final String label;
  final String value;
  const _Field(this.icon, this.label, this.value);
}

// ── Convenience constructors for the two demo personas ─────────────────────

class ArjunDriverCard extends StatelessWidget {
  final VoidCallback onFill;
  const ArjunDriverCard({super.key, required this.onFill});

  @override
  Widget build(BuildContext context) {
    return DemoPersonaCard(
      role: 'driver',
      name: 'Arjun Reddy',
      phone: '9876543210',
      onFill: onFill,
      fields: const [
        _Field(Icons.badge, 'Licence No', 'TS0120230012345'),
        _Field(Icons.image_outlined, 'Licence Photo', 'example.com/licence-arjun.jpg'),
        _Field(Icons.description_outlined, 'RC Number', 'TS09AB1234'),
        _Field(Icons.directions_car, 'Vehicle', 'Maruti Swift'),
        _Field(Icons.numbers, 'Veh. Number', 'TS09AB1234'),
        _Field(Icons.event_seat, 'Seats', '3'),
        _Field(Icons.location_on_outlined, 'Post Ride', 'BVRIT Hyderabad → Hitech City Metro'),
      ],
    );
  }
}

class PriyaPassengerCard extends StatelessWidget {
  final VoidCallback onFill;
  const PriyaPassengerCard({super.key, required this.onFill});

  @override
  Widget build(BuildContext context) {
    return DemoPersonaCard(
      role: 'passenger',
      name: 'Priya Sharma',
      phone: '9123456780',
      onFill: onFill,
      fields: const [
        _Field(Icons.alternate_email, 'Email', 'priya.sharma@bvrit.ac.in'),
        _Field(Icons.school_outlined, 'College ID', 'BVRIT-2023-CS-042'),
        _Field(Icons.emergency_outlined, 'Emergency', '9000012345'),
        _Field(Icons.photo_camera_outlined, 'Photo', 'example.com/photo-priya.jpg'),
      ],
    );
  }
}
