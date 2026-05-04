import 'package:flutter/material.dart';
// Jika ingin memakai AppBar standar:
import '../../home/widgets/home_app_bar.dart';
// Import Profile Widgets
import '../widgets/profile_header.dart';
import '../widgets/listening_stats_bento.dart';
import '../widgets/favorite_genres.dart';
import '../widgets/account_settings_list.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8FF),
      extendBody: true,
      appBar: const HomeAppBar(), // Reusable dari Home Screen
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: 20.0,
          right: 20.0,
          top: 16.0,
          bottom: 120.0,
        ),
        child: const Column(
          children: [
            ProfileHeader(),
            SizedBox(height: 32),
            ListeningStatsBento(),
            SizedBox(height: 32),
            FavoriteGenres(),
            SizedBox(height: 32),
            AccountSettingsList(),
          ],
        ),
      ),
    );
  }
}
