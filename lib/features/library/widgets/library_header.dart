import 'package:flutter/material.dart';

class LibraryHeader extends StatelessWidget {
  const LibraryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your Library',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w800,
            color: Color(0xFF131B2E),
            letterSpacing: -0.5,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'Playlists, saved songs, and albums.',
          style: TextStyle(
            fontSize: 16,
            color: Color(0xFF6D7B6C), // text-outline
          ),
        ),
      ],
    );
  }
}
