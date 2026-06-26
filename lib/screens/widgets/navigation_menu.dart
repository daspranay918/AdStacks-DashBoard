import 'package:flutter/material.dart';

import 'menu_item.dart';

class NavigationMenu extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const NavigationMenu({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final bool isMobile = width < 768;

    final double itemHeight = isMobile ? 42 : 46;
    final double spacing = isMobile ? 4 : 2;

    final items = [
      (Icons.home_filled, 'Home'),
      (Icons.people_outline, 'Employees'),
      (Icons.fact_check_outlined, 'Attendance'),
      (Icons.calendar_month_outlined, 'Summary'),
      (Icons.info_outline, 'Information'),
    ];

    return SizedBox(
      height: items.length * (itemHeight + spacing),
      child: Stack(
        children: [
          AnimatedPositioned(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeInOut,
            top: selectedIndex * (itemHeight + spacing),
            left: 0,
            right: 0,
            child: Container(
              height: itemHeight,
              decoration: const BoxDecoration(
                color: Color(0xffF5F5F5),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  bottomLeft: Radius.circular(28),
                ),
              ),
            ),
          ),

          Column(
            children: List.generate(
              items.length,
              (index) => Padding(
                padding: EdgeInsets.only(bottom: spacing),
                child: SizedBox(
                  height: itemHeight,
                  child: MenuItem(
                    icon: items[index].$1,
                    title: items[index].$2,
                    selected: selectedIndex == index,
                    onTap: () => onItemSelected(index),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}