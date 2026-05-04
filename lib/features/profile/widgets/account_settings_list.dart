import 'package:flutter/material.dart';

class AccountSettingsList extends StatelessWidget {
  const AccountSettingsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF2F3FF), // surface-container-low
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
        children: [
          _buildSettingsItem(
            icon: Icons.person_outline_rounded,
            label: 'Edit Profile',
            showBorder: true,
          ),
          _buildSettingsItem(
            icon: Icons.credit_card_rounded,
            label: 'Subscription',
            showBorder: true,
          ),
          _buildSettingsItem(
            icon: Icons.notifications_none_rounded,
            label: 'Notifications',
            showBorder: true,
          ),
          _buildSettingsItem(
            icon: Icons.logout_rounded,
            label: 'Log Out',
            isError: true,
            showBorder: false,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String label,
    bool isError = false,
    required bool showBorder,
  }) {
    final color = isError ? const Color(0xFFBA1A1A) : const Color(0xFF131B2E);
    final iconColor = isError
        ? const Color(0xFFBA1A1A)
        : const Color(0xFF6D7B6C);

    return InkWell(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: showBorder
              ? const Border(bottom: BorderSide(color: Color(0xFFD2D9F4)))
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon, color: iconColor),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: color,
                  ),
                ),
              ],
            ),
            if (!isError)
              const Icon(Icons.chevron_right_rounded, color: Color(0xFF6D7B6C)),
          ],
        ),
      ),
    );
  }
}
