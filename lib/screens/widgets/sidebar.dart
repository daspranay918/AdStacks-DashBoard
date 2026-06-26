import 'package:flutter/material.dart';

import 'navigation_menu.dart';
import 'profile_card.dart';
import 'sidebar_footer.dart';
import 'sidebar_logo.dart';
import 'workspace_section.dart';

class Sidebar extends StatefulWidget {
  const Sidebar({super.key});

  @override
  State<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<Sidebar> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(right: BorderSide(color: Color(0xFFF1F1F1))),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // ---------------- Logo ----------------
            const SizedBox(height: 12),

            LayoutBuilder(
              builder: (context, constraints) {
                return Padding(
                  padding: EdgeInsets.only(left: constraints.maxWidth * 0.42),
                  child: const SidebarLogo(),
                );
              },
            ),

            const SizedBox(height: 12),

            // ---------------- Divider ----------------
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: Divider(thickness: 2, height: 1, color: Color(0xFFDADADA)),
            ),

            // ---------------- Profile ----------------
            const SizedBox(height: 16),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: ProfileCard(),
            ),

            const SizedBox(height: 16),

            // ---------------- Divider ----------------
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: Divider(thickness: 2, height: 1, color: Color(0xFFDADADA)),
            ),

            // ---------------- Middle ----------------
            Expanded(
              child: Column(
                children: [
                  const SizedBox(height: 8),

                  NavigationMenu(
                    selectedIndex: selectedIndex,
                    onItemSelected: (index) {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                  ),

                  const SizedBox(height: 8),

                  const WorkspaceSection(),

                  const Spacer(),
                ],
              ),
            ),

            // ---------------- Footer ----------------
            const SidebarFooter(),
          ],
        ),
      ),
    );
  }
}
