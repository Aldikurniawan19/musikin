import 'dart:ui';
import 'package:flutter/material.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: AppBar(
          backgroundColor: Colors.white.withOpacity(0.5),
          elevation: 0,
          scrolledUnderElevation: 0,
          title: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://lh3.googleusercontent.com/aida-public/AB6AXuAhQBgPvd3yoKWipMp9rjz0yFLyK_A3taaIfn07rVGcXLwdyktJdvmfDEyVtn8siUNUDvNWQ8-HU64cFIlDG6qKv9bx0u-X00V8ogLepC6qF6FpT1XL-bIb_JGf5RnD_6yX0n4KCtXlBK97MC-cyRmvpI-1rEu48Z4Aqm8jArvxof5Li7murH0ZDgwn58hJFXDMh54PNRWj4naY7LdxwGqCTvIQDRcsYraoloIFk7qPu1qxrZQhPJfhiIqIaiu4biqcrF3jNhJCp0o',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'VibeStream',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF22C55E),
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(
                Icons.settings_outlined,
                color: Color(0xFF475569),
              ),
              onPressed: () {},
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
