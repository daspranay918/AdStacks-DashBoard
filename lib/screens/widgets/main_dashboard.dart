import 'package:flutter/material.dart';

import 'banner_card.dart';
import 'performance_card.dart';
import 'projects_card.dart';
import 'top_bar.dart';
import 'top_creators_card.dart';

class MainDashboard extends StatelessWidget {
  const MainDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final bool isMobile = width < 768;
    final bool isTablet = width >= 768 && width < 1200;

    return Container(
      color: const Color(0xFFF5F7FB),
      padding: EdgeInsets.fromLTRB(
        isMobile
            ? 12
            : isTablet
                ? 18
                : 24,
        8,
        isMobile
            ? 12
            : isTablet
                ? 18
                : 24,
        20,
      ),
      child: Column(
        children: [
          const TopBar(),

          SizedBox(
            height: isMobile ? 12 : 14,
          ),

          const BannerCard(),

          SizedBox(
            height: isMobile ? 14 : 18,
          ),

          SizedBox(
            height: isMobile
                ? 220
                : isTablet
                    ? 225
                    : 230,
            child: Row(
              children: [
                const Expanded(
                  child: ProjectsCard(),
                ),

                SizedBox(
                  width: isMobile
                      ? 10
                      : isTablet
                          ? 14
                          : 18,
                ),

                const Expanded(
                  child: TopCreatorsCard(),
                ),
              ],
            ),
          ),

          SizedBox(
            height: isMobile ? 14 : 18,
          ),

          const Expanded(
            child: PerformanceCard(),
          ),
        ],
      ),
    );
  }
}