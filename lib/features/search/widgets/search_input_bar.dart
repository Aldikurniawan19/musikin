import 'package:flutter/material.dart';

class SearchInputBar extends StatelessWidget {
  final ValueChanged<String>? onChanged;

  const SearchInputBar({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: 'Search tracks, artists...',
          hintStyle: const TextStyle(color: Color(0xFF6D7B6C), fontSize: 16),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: Color(0xFF6D7B6C),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
          isDense: true,
        ),
        style: const TextStyle(
          fontSize: 16,
          color: Color(0xFF131B2E),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
