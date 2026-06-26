import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final bool isMobile = screenWidth < 768;

    return Column(
      children: [
        CircleAvatar(
          radius: isMobile ? 32 : 30,
          backgroundColor: const Color(0xFFE8B93B),
          child: CircleAvatar(
            radius: isMobile ? 28 : 27,
            backgroundColor: Colors.grey.shade300,
            child: Icon(
              Icons.person,
              size: isMobile ? 30 : 28,
              color: Colors.white,
            ),
          ),
        ),

        SizedBox(height: isMobile ? 12 : 10),

        Text(
          'Pooja Mishra',
          style: TextStyle(
            fontSize: isMobile ? 14 : 13,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),

        SizedBox(height: isMobile ? 10 : 8),

        Container(
          width: isMobile ? 86 : 78,
          height: isMobile ? 30 : 26,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFD8CCFF),
            ),
          ),
          child: Text(
            'Admin',
            style: TextStyle(
              fontSize: isMobile ? 12 : 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}