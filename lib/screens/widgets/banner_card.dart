import 'package:flutter/material.dart';

class BannerCard extends StatelessWidget {
  const BannerCard({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final bool isMobile = screenWidth < 768;
    final bool isTablet = screenWidth >= 768 && screenWidth < 1200;

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        width: double.infinity,
        height: isMobile
            ? 150
            : isTablet
                ? 165
                : 178,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/banner.png',
              fit: BoxFit.cover,
            ),

            Padding(
              padding: EdgeInsets.only(
                left: isMobile ? 16 : 22,
                top: isMobile ? 14 : 16,
                right: 16,
              ),
              child: SizedBox(
                width: isMobile
                    ? 180
                    : isTablet
                        ? 210
                        : 235,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "ETHEREUM 2.0",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: isMobile ? 7 : 8.5,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      "Top Rating\nProject",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isMobile
                            ? 17
                            : isTablet
                                ? 18
                                : 20,
                        fontWeight: FontWeight.bold,
                        height: 1,
                      ),
                    ),

                    SizedBox(
                      height: isMobile ? 6 : 8,
                    ),

                    Text(
                      "Trending project and high rating\nProject Created by team.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: isMobile ? 9 : 11,
                        height: 1.2,
                      ),
                    ),

                    const Spacer(),

                    SizedBox(
                      height: isMobile ? 30 : 34,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF241A43),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 22),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          "Learn More.",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isMobile ? 10 : 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(
                      height: isMobile ? 10 : 14,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}