import 'package:flutter/material.dart';

import '../widgets/main_dashboard.dart';
import '../widgets/right_panel.dart';
import '../widgets/sidebar.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    // ===========================
    // Desktop
    // ===========================
    if (width >= 1200) {
      return const Scaffold(
        body: Row(
          children: [
            Expanded(flex: 18, child: Sidebar()),
            Expanded(flex: 58, child: MainDashboard()),
            Expanded(flex: 24, child: RightPanel()),
          ],
        ),
      );
    }

    // ===========================
    // Tablet
    // ===========================
    if (width >= 768) {
      return Scaffold(
        endDrawer: const Drawer(
          width: 340,
          child: SafeArea(child: RightPanel()),
        ),
        body: const Row(
          children: [
            Expanded(flex: 22, child: Sidebar()),
            Expanded(flex: 78, child: MainDashboard()),
          ],
        ),
      );
    }

    // ===========================
    // Mobile
    // ===========================
    return Scaffold(
      drawer: const Drawer(child: Sidebar()),

      endDrawer: const Drawer(width: 340, child: SafeArea(child: RightPanel())),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),

        title: const Text("Dashboard", style: TextStyle(color: Colors.black)),

        actions: [
          Builder(
            builder: (context) {
              return IconButton(
                onPressed: () {
                  Scaffold.of(context).openEndDrawer();
                },
                icon: const Icon(
                  Icons.settings,
                  color: Color(0xff2D2644),
                  size: 28,
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: const MainDashboard(),
    );
  }
}
