import 'package:flutter/material.dart';

import 'creator_tile.dart';

class TopCreatorsCard extends StatelessWidget {
  const TopCreatorsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final bool isMobile = width < 768;

    final creators = [
      (
        email: '@maddison_c21',
        artworks: 9821,
        progress: .90,
        color: const Color(0xffE8C4A2),
      ),
      (
        email: '@karl.will02',
        artworks: 7032,
        progress: .82,
        color: const Color(0xff6B4A3A),
      ),
      (
        email: '@maddison_c21',
        artworks: 9821,
        progress: .88,
        color: const Color(0xffCFA48A),
      ),
      (
        email: '@maddison_c21',
        artworks: 9821,
        progress: .92,
        color: const Color(0xffE0B89A),
      ),
      (
        email: '@alex_ross',
        artworks: 8125,
        progress: .86,
        color: const Color(0xffD59B72),
      ),
      (
        email: '@john_smith',
        artworks: 6954,
        progress: .80,
        color: const Color(0xffAF7F63),
      ),
      (
        email: '@emma_21',
        artworks: 9215,
        progress: .94,
        color: const Color(0xffD7A789),
      ),
      (
        email: '@lucas.dev',
        artworks: 7520,
        progress: .87,
        color: const Color(0xffC18D74),
      ),
    ];

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: const BoxDecoration(color: Color(0xff1B2250)),
        child: Column(
          children: [
            // ================= Header =================
            Container(
              color: const Color(0xff252D63),
              padding: EdgeInsets.fromLTRB(
                isMobile ? 14 : 18,
                18,
                isMobile ? 14 : 18,
                14,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Top Creators",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isMobile ? 15 : 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 18),

                  Row(
                    children: [
                      Expanded(
                        flex: 5,
                        child: Text(
                          "Name",
                          style: TextStyle(
                            color: const Color(0xff8B90B5),
                            fontSize: isMobile ? 10 : 11,
                          ),
                        ),
                      ),

                      Expanded(
                        flex: 2,
                        child: Text(
                          "Artworks",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xff8B90B5),
                            fontSize: isMobile ? 10 : 11,
                          ),
                        ),
                      ),

                      Expanded(
                        flex: 4,
                        child: Text(
                          "Rating",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xff8B90B5),
                            fontSize: isMobile ? 10 : 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Container(height: 1, color: const Color(0xff313969)),

            // ================= Scrollable List =================
            Expanded(
              child: Container(
                color: const Color(0xff1B2250),
                padding: EdgeInsets.fromLTRB(
                  isMobile ? 14 : 18,
                  10,
                  isMobile ? 14 : 18,
                  10,
                ),
                child: ScrollConfiguration(
                  behavior: const ScrollBehavior().copyWith(scrollbars: false),
                  child: ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    itemCount: creators.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final creator = creators[index];

                      return CreatorTile(
                        email: creator.email,
                        artworks: creator.artworks,
                        progress: creator.progress,
                        avatarColor: creator.color,
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
