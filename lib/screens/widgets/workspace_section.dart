import 'package:flutter/material.dart';

class WorkspaceSection extends StatelessWidget {
  const WorkspaceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final bool isMobile = width < 768;

    final workspaces = ['Adstacks', 'Finance'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 44,
          color: const Color(0xFFEFEFFF),
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16 : 20,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'WORKSPACES',
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    letterSpacing: .3,
                  ),
                ),
              ),

              InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(20),
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child: Icon(
                    Icons.add,
                    size: 20,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 4),

        ...List.generate(
          workspaces.length,
          (index) => _WorkspaceTile(
            title: workspaces[index],
          ),
        ),
      ],
    );
  }
}

class _WorkspaceTile extends StatelessWidget {
  final String title;

  const _WorkspaceTile({
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 768;

    return InkWell(
      onTap: () {},
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 16 : 20,
          vertical: 6,
        ),
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: isMobile ? 8 : 18),
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: isMobile ? 13 : 14,
                    color: Colors.black87,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),

            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 20,
              color: Colors.black87,
            ),
          ],
        ),
      ),
    );
  }
}