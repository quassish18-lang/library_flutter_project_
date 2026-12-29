import 'package:flutter/material.dart';

class BorrowLocationSection extends StatelessWidget {
  final TextEditingController locationController;
  final ValueChanged<String> onChanged;

  const BorrowLocationSection({
    super.key,
    required this.locationController,
    required this.onChanged,
  });

  static const List<String> _quickLocations = [
    "Damascus - Al-Mazzeh",
    "Damascus - Shaalan",
    "University Library",
    "Home Delivery",
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Pickup / Delivery Location",
          style: TextStyle(
            fontSize: 15.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: locationController,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: "Enter your street, area, or meeting point...",
            hintStyle: TextStyle(
              fontSize: 13.5,
            ),
            prefixIcon: const Icon(
              Icons.location_on_rounded,
              color: Color(0xFF00D1FF),
            ),
            filled: true,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 15,
              horizontal: 16,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(
                color: Color(0xFF00D1FF),
                width: 1.6,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _quickLocations.map((place) {
              final isSelected = locationController.text.trim() == place;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ActionChip(
                  onPressed: () {
                    locationController.text = place;
                    onChanged(place);
                  },
                  backgroundColor: isSelected
                      ? const Color(0xFF7C5CFF).withOpacity(0.32)
                      : const Color.fromARGB(255, 142, 123, 123).withOpacity(0.06),
                  side: BorderSide(
                    color: isSelected
                        ? const Color(0xFF9E8BFF)
                        : const Color.fromARGB(255, 124, 109, 109).withOpacity(0.15),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  label: Text(
                    place,
                    style: TextStyle(
                      color: isSelected ? Colors.white : const Color.fromARGB(255, 145, 131, 131),
                      fontSize: 12,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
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