import 'package:flutter/material.dart';
import '../../../core/widgets/section_title.dart';

class FavoriteGenres extends StatelessWidget {
  const FavoriteGenres({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'Favorite Genres'),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8.0,
          runSpacing: 8.0,
          children: [
            _buildChip('Indie Pop', isPrimary: true),
            _buildChip('Synthwave', isPrimary: false),
            _buildChip('Alternative R&B', isPrimary: false),
            _buildChip('Lo-Fi Beats', isPrimary: false),
            _buildChip('Electronic', isPrimary: false),
          ],
        ),
      ],
    );
  }

  Widget _buildChip(String label, {required bool isPrimary}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isPrimary ? const Color(0xFF22C55E) : const Color(0xFFEAEDFF),
        borderRadius: BorderRadius.circular(24),
        border: isPrimary ? null : Border.all(color: const Color(0xFFBCCBB9)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isPrimary ? Colors.white : const Color(0xFF131B2E),
        ),
      ),
    );
  }
}
