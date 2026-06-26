import 'package:flutter/material.dart';

class AnniversaryCard extends StatelessWidget {
  const AnniversaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
      decoration: BoxDecoration(
        color: const Color(0xff463C63),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          //================ TITLE ==================
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "✨",
                  style: TextStyle(fontSize: 18),
                ),

                Spacer(),

                Text(
                  "Anniversary",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    letterSpacing: .2,
                  ),
                ),

                Spacer(),

                Text(
                  "✨",
                  style: TextStyle(fontSize: 18),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          //================ AVATARS ==================
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _avatar(),
              const SizedBox(width: 12),
              _avatar(),
              const SizedBox(width: 12),
              _avatar(),
            ],
          ),

          const SizedBox(height: 8),

          //================ TOTAL ==================
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Total",
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 12,
                ),
              ),

              const SizedBox(width: 16),

              Container(
                width: 1,
                height: 20,
                color: Colors.white24,
              ),

              const SizedBox(width: 16),

              const Text(
                "3",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(width: 16),

              Container(
                width: 1,
                height: 20,
                color: Colors.white24,
              ),
            ],
          ),

          const Spacer(),

          SizedBox(
            width: double.infinity,
            height: 32,
            child: ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffA45DFF),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: const Icon(
                Icons.send_outlined,
                color: Colors.white,
                size: 15,
              ),
              label: const Text(
                "Anniversary Wishing",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _avatar() {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xff544775),
            border: Border.all(
              color: const Color(0xff6E5AA6),
              width: 2,
            ),
          ),
        ),

        const Positioned(
          top: 7,
          child: CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xff5B4D7E),
            child: Icon(
              Icons.person,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),

        const Positioned(
          top: -8,
          child: Text(
            "🎉",
            style: TextStyle(fontSize: 15),
          ),
        ),
      ],
    );
  }
}