import 'package:flutter/material.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final bool isDesktop = width >= 1200;
    final bool isMobile = width < 768;

    return SizedBox(
      height: 52,
      child: Row(
        children: [
          const Text(
            "Home",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Color(0xFF9A9A9A),
            ),
          ),

          const Spacer(),

          // Search Box
          SizedBox(
            width: isMobile ? 170 : 300,
            height: 44,
            child: TextField(
              textAlignVertical: TextAlignVertical.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFF2D2644),

                hintText: "Search",

                hintStyle: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),

                suffixIcon: const Icon(
                  Icons.search,
                  color: Colors.white70,
                  size: 20,
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Right Drawer Button
          if (!isDesktop) ...[
            const SizedBox(width: 12),

            Builder(
              builder: (context) {
                return InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    Scaffold.of(context).openEndDrawer();
                  },
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xff2D2644),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.calendar_month_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}