import 'dart:ui';
import 'package:flutter/material.dart';

class PinnedBentoGrid extends StatelessWidget {
  const PinnedBentoGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Liked Songs Card
        Expanded(
          child: _buildPinnedCard(
            title: 'Liked Songs',
            subtitle: '428 tracks',
            icon: Icons.favorite_rounded,
            iconColor: const Color(0xFF22C55E),
            gradientColors: [
              const Color(0xFF82ABFF),
              const Color(0xFFE2E7FF),
            ], // tertiary-container to surface-high
          ),
        ),
        const SizedBox(width: 16),
        // New Episodes Card
        Expanded(
          child: _buildPinnedCard(
            title: 'New Episodes',
            subtitle: 'Updated today',
            icon: Icons.podcasts_rounded,
            iconColor: const Color(0xFF006C49),
            gradientColors: [
              const Color(0xFF6CF8BB),
              const Color(0xFFF2F3FF),
            ], // secondary-container to surface-low
          ),
        ),
      ],
    );
  }

  Widget _buildPinnedCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required List<Color> gradientColors,
  }) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Icon with blur backdrop
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor),
              ),
            ),
          ),
          // Texts
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF003D88), // Sesuaikan kontras
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 14, color: Color(0xFF003D88)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
