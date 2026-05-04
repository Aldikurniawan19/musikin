import 'package:flutter/material.dart';

class FilterChipsRow extends StatefulWidget {
  const FilterChipsRow({super.key});

  @override
  State<FilterChipsRow> createState() => _FilterChipsRowState();
}

class _FilterChipsRowState extends State<FilterChipsRow> {
  int _selectedIndex = 0;
  final List<String> _filters = [
    'All',
    'Playlists',
    'Albums',
    'Artists',
    'Downloaded',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: _filters.asMap().entries.map((entry) {
          final int index = entry.key;
          final String label = entry.value;
          final bool isActive = index == _selectedIndex;

          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                decoration: BoxDecoration(
                  color: isActive
                      ? const Color(0xFF22C55E)
                      : Colors.transparent, // primary-container
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isActive
                        ? const Color(0xFF22C55E)
                        : const Color(0xFFBCCBB9), // outline-variant
                  ),
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isActive ? Colors.white : const Color(0xFF131B2E),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
