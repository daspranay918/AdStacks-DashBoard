import 'package:flutter/material.dart';

class SidebarLogo extends StatelessWidget {
  const SidebarLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Image.asset(
      'assets/images/logo.png',
      width: isMobile ? 160 : 180,
      height: isMobile ? 50 : 55,
      fit: BoxFit.contain,
      alignment: Alignment.centerLeft,
    );
  }
}