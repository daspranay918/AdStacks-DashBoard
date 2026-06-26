import 'package:flutter/material.dart';

class ProjectTile extends StatefulWidget {
  final bool isSelected;
  final String title;
  final String subtitle;

  const ProjectTile({
    super.key,
    required this.isSelected,
    required this.title,
    required this.subtitle,
  });

  @override
  State<ProjectTile> createState() => _ProjectTileState();
}

class _ProjectTileState extends State<ProjectTile> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final bool isMobile = screenWidth < 768;
    final bool isTablet = screenWidth >= 768 && screenWidth < 1200;

    final double tileHeight = isMobile
        ? 46
        : isTablet
        ? 44
        : 42;

    return AnimatedScale(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      scale: widget.isSelected ? 1.02 : 1.0,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeInOut,
        margin: const EdgeInsets.only(bottom: 8),
        height: tileHeight,
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 10),
        decoration: BoxDecoration(
          color: widget.isSelected
              ? const Color(0xFFE54868)
              : const Color(0xFF2B3365),
          borderRadius: BorderRadius.circular(12),
          boxShadow: widget.isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFFE54868).withValues(alpha: 0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Row(
          children: [
            Container(
              width: isMobile ? 30 : 28,
              height: isMobile ? 30 : 28,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.folder,
                color: Colors.white,
                size: isMobile ? 18 : 16,
              ),
            ),

            SizedBox(width: isMobile ? 12 : 10),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isMobile ? 12 : 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    widget.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: isMobile ? 10 : 9,
                    ),
                  ),
                ],
              ),
            ),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, animation) {
                return ScaleTransition(
                  scale: animation,
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
              child: widget.isSelected
                  ? Icon(
                      Icons.edit,
                      key: const ValueKey('edit'),
                      color: Colors.white,
                      size: isMobile ? 18 : 16,
                    )
                  : Icon(
                      Icons.arrow_forward_ios,
                      key: const ValueKey('arrow'),
                      color: Colors.white60,
                      size: isMobile ? 13 : 12,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
