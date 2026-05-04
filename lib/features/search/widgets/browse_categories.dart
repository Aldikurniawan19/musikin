import 'package:flutter/material.dart';
import '../../../core/widgets/section_title.dart';

class BrowseCategories extends StatelessWidget {
  final void Function(String tag)? onCategoryTap;

  const BrowseCategories({super.key, this.onCategoryTap});

  static const List<_CategoryData> _categories = [
    _CategoryData('Pop', Icons.music_note_rounded, Color(0xFFFFEBEE), Color(0xFFE53935)),
    _CategoryData('Rock', Icons.flash_on_rounded, Color(0xFFFFF3E0), Color(0xFFEF6C00)),
    _CategoryData('Electronic', Icons.graphic_eq_rounded, Color(0xFFE8EAF6), Color(0xFF3F51B5)),
    _CategoryData('Jazz', Icons.piano_rounded, Color(0xFFFCE4EC), Color(0xFFC2185B)),
    _CategoryData('Hip Hop', Icons.headphones_rounded, Color(0xFFE0F2F1), Color(0xFF00897B)),
    _CategoryData('Classical', Icons.library_music_rounded, Color(0xFFF3E5F5), Color(0xFF7B1FA2)),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'Browse All'),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 2.2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: _categories.map((cat) {
            return _CategoryCard(
              data: cat,
              onTap: () => onCategoryTap?.call(cat.tag.toLowerCase()),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _CategoryData {
  final String tag;
  final IconData icon;
  final Color bgColor;
  final Color iconColor;

  const _CategoryData(this.tag, this.icon, this.bgColor, this.iconColor);
}

class _CategoryCard extends StatelessWidget {
  final _CategoryData data;
  final VoidCallback? onTap;

  const _CategoryCard({required this.data, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: data.bgColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: data.iconColor.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(data.icon, color: data.iconColor, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  data.tag,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: data.iconColor,
                  ),
                ),
              ),
              Icon(Icons.chevron_right_rounded,
                  color: data.iconColor.withOpacity(0.5), size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
