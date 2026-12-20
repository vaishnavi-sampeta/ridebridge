import 'package:flutter/material.dart';

import '../utils/geo.dart';

/// Text field for choosing a pickup/drop place, with preset location chips
/// underneath (metro stations marked with 🚇). Shared by the Post Ride form
/// and the passenger's Request Ride sheet so both sides of a match resolve
/// addresses to coordinates the same way.
class PresetLocationField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final Color iconColor;
  final String? Function(String?)? validator;

  const PresetLocationField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    required this.iconColor,
    this.validator,
  });

  @override
  State<PresetLocationField> createState() => _PresetLocationFieldState();
}

class _PresetLocationFieldState extends State<PresetLocationField> {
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
            children: presetLocations.map((loc) {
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
