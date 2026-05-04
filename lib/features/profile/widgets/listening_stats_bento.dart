import 'package:flutter/material.dart';
import '../../../core/widgets/section_title.dart';

class ListeningStatsBento extends StatelessWidget {
  const ListeningStatsBento({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'Listening Stats'),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                icon: Icons.schedule_rounded,
                iconColor: const Color(0xFF22C55E),
                label: 'HOURS PLAYED',
                value: '342',
                unit: 'hrs',
                subValue: '+12% this month',
                subValueColor: const Color(0xFF22C55E),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildStatCard(
                icon: Icons.album_rounded,
                iconColor: const Color(0xFF005AC2), // tertiary
                label: 'ALBUMS DISCOVERED',
                value: '89',
                subValue: 'Across 14 genres',
                subValueColor: const Color(0xFF6D7B6C),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Top Artist Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFF2F3FF),
                Color(0xFFEAEDFF),
              ], // surface-container-low to surface-container
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'TOP ARTIST',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6D7B6C),
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'The Midnight',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF131B2E),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Top 2% of listeners',
                    style: TextStyle(fontSize: 14, color: Color(0xFF6D7B6C)),
                  ),
                ],
              ),
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://lh3.googleusercontent.com/aida-public/AB6AXuBtCrTZ6UzpvkMo2TXXPqi9yxRTQnBzfQA_hbApCaZV7a_-9_nSTZ5-Ch8ry8kEs8U7pZKOaC-KLaomX3TfzHuVv5o2qBolysnpu8mi5qvzb6t5CwmQuvoHKTyc_bbcoX1gRH07m03UrrsAg7-LFPAONqVs910pZdHQoZraOU9gS3F41cm2g0HWsdQpDWCVeWvvH9p4m3fWk339uxBZcJ3Q33KnHCUEqrFiWGGUm0e-yDzAKWPSdg_VMBAMD6Ma9Zlklw1GHrT9guU',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    String? unit,
    required String subValue,
    required Color subValueColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F3FF),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 18),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF6D7B6C),
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF131B2E),
                ),
              ),
              if (unit != null) ...[
                const SizedBox(width: 4),
                Text(
                  unit,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF6D7B6C),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Text(subValue, style: TextStyle(fontSize: 14, color: subValueColor)),
        ],
      ),
    );
  }
}
