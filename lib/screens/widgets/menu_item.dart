import 'package:flutter/material.dart';

class MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const MenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final bool isMobile = screenWidth < 768;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: SizedBox(
        height: isMobile ? 44 : 42,
        child: Padding(
          padding: EdgeInsets.only(
            left: isMobile ? 18 : 22,
            right: isMobile ? 16 : 18,
          ),
          child: Row(
            children: [
              Container(
                width: isMobile ? 30 : 28,
                height: isMobile ? 30 : 28,
                decoration: BoxDecoration(
                  color: selected
                      ? Colors.black
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  size: isMobile ? 21 : 19,
                  color: selected
                      ? Colors.white
                      : Colors.black87,
                ),
              ),

              SizedBox(
                width: isMobile ? 14 : 18,
              ),

              Expanded(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: isMobile ? 13.5 : 14,
                    fontWeight: selected
                        ? FontWeight.w600
                        : FontWeight.w400,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}