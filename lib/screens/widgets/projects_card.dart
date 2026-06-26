import 'package:flutter/material.dart';

import 'project_tile.dart';

class ProjectsCard extends StatefulWidget {
  const ProjectsCard({super.key});

  @override
  State<ProjectsCard> createState() => _ProjectsCardState();
}

class _ProjectsCardState extends State<ProjectsCard> {
  int selectedIndex = 0;

  final List<Map<String, String>> projects = [
    {
      "title": "Technology behind Blockchain",
      "subtitle": "Project #1 • See project details",
    },
    {
      "title": "Technology behind Blockchain",
      "subtitle": "Project #2 • See project details",
    },
    {
      "title": "Technology behind Blockchain",
      "subtitle": "Project #3 • See project details",
    },
    {
      "title": "Technology behind Blockchain",
      "subtitle": "Project #4 • See project details",
    },
    {
      "title": "Technology behind Blockchain",
      "subtitle": "Project #5 • See project details",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final bool isMobile = width < 768;
    final bool isTablet = width >= 768 && width < 1200;

    return Container(
      padding: EdgeInsets.all(
        isMobile
            ? 10
            : isTablet
                ? 12
                : 14,
      ),
      decoration: BoxDecoration(
        color: const Color(0xff1D255A),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: isMobile ? 10 : 14,
              top: isMobile ? 8 : 12,
            ),
            child: Text(
              "All Projects",
              style: TextStyle(
                color: Colors.white,
                fontSize: isMobile
                    ? 14
                    : 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          SizedBox(
            height: isMobile
                ? 16
                : 26,
          ),

          Expanded(
            child: ScrollConfiguration(
              behavior: const ScrollBehavior().copyWith(
                scrollbars: false,
              ),
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: projects.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: ProjectTile(
                      isSelected: selectedIndex == index,
                      title: projects[index]["title"]!,
                      subtitle: projects[index]["subtitle"]!,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}