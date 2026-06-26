import 'package:flutter/material.dart';

class SidebarFooter extends StatelessWidget {
  const SidebarFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final bool isMobile = screenWidth < 768;

    return Padding(
      padding: EdgeInsets.only(
        left: isMobile ? 18 : 22,
        right: isMobile ? 18 : 22,
        bottom: isMobile ? 20 : 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _FooterItem(
            icon: Icons.settings_outlined,
            title: 'Setting',
            isMobile: isMobile,
            onTap: () {},
          ),

          const SizedBox(height: 6),

          _FooterItem(
            icon: Icons.logout_outlined,
            title: 'Logout',
            isMobile: isMobile,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _FooterItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isMobile;
  final VoidCallback onTap;

  const _FooterItem({
    required this.icon,
    required this.title,
    required this.isMobile,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        height: isMobile ? 42 : 38,
        child: Row(
          children: [
            Container(
              width: isMobile ? 30 : 28,
              height: isMobile ? 30 : 28,
              alignment: Alignment.center,
              child: Icon(
                icon,
                size: isMobile ? 21 : 19,
                color: Colors.black87,
              ),
            ),

            SizedBox(
              width: isMobile ? 14 : 16,
            ),

            Expanded(
              child: Text(
                title,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: isMobile ? 13.5 : 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}