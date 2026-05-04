import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 25,
                    offset: const Offset(0, 10),
                  ),
                ],
                image: const DecorationImage(
                  image: NetworkImage(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuATK3hiOKViBn1VD07banGaVLwIY0QQdYz1a6OHd0dnN38uLMOCca6EDGzm-IoO3pmw464tsVlDBswsD_tzT8M4QHas9v7mBC8TDPL_dKpu7hBim9CZek039PD9soMkE1Yt5JRFy0ptK91b3j_LXnxEFAONEiwA1_GbYwCTNYTE6DA8mRebBInnUAfog7hU4USY9VNtsjvt5P4ivIH_VFNW_VNrMrc-OK9fb9r3pH-ISnBIDju_Teo7MTsVOfsq2HWSKzHSUBBHzFY',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: const Color(0xFF22C55E), // primary-container
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(
                  Icons.edit_rounded,
                  color: Colors.white,
                  size: 16,
                ),
                onPressed: () {},
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'Alex Morgan',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF131B2E),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Premium Member since 2021',
          style: TextStyle(fontSize: 14, color: Color(0xFF6D7B6C)),
        ),
      ],
    );
  }
}
