import 'package:flutter/material.dart';

class CreatorTile extends StatelessWidget {
  final String email;
  final double progress;
  final int artworks;
  final Color avatarColor;

  const CreatorTile({
    super.key,
    required this.email,
    required this.progress,
    required this.artworks,
    required this.avatarColor,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final bool isMobile = width < 768;
    final bool isTablet = width >= 768 && width < 1200;

    return Row(
      children: [
        CircleAvatar(
          radius: isMobile ? 14 : 12,
          backgroundColor: avatarColor,
          child: Icon(
            Icons.person,
            color: Colors.white,
            size: isMobile ? 16 : 14,
          ),
        ),

        SizedBox(width: isMobile ? 8 : 10),

        // Name
        Expanded(
          flex: 5,
          child: Text(
            email,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white,
              fontSize: isMobile ? 10 : 10.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        SizedBox(width: isTablet ? 8 : 12),

        // Artworks
        Expanded(
          flex: 2,
          child: Text(
            artworks.toString(),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: isMobile ? 10 : 10.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        SizedBox(width: isTablet ? 8 : 12),

        // Rating Bar
        Expanded(
          flex: 4,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: isMobile ? 8 : 10,
              backgroundColor: const Color(0xff37406D),
              valueColor: const AlwaysStoppedAnimation(
                Color(0xff7B61FF),
              ),
            ),
          ),
        ),
      ],
    );
  }
}