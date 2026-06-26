import 'package:flutter/material.dart';

import 'anniversary_card.dart';
import 'birthday_card.dart';
import 'calendar_card.dart';

class RightPanel extends StatelessWidget {
  const RightPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ===========================
        // Header
        // ===========================
        Container(
          color: const Color(0xFFF5F7FB),
          padding: const EdgeInsets.only(
            left: 22,
            right: 18,
            top: 16,
            bottom: 16,
          ),
          child: Row(
            children: [
              const Icon(
                Icons.event_note_outlined,
                size: 23,
                color: Color(0xff2B2B2B),
              ),

              const SizedBox(width: 16),

              Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(
                    Icons.notifications_none_rounded,
                    size: 23,
                    color: Color(0xff2B2B2B),
                  ),

                  Positioned(
                    top: 1,
                    right: 0,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: const Color(0xffF9C80E),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(width: 16),

              const Icon(
                Icons.power_settings_new_rounded,
                size: 23,
                color: Color(0xff2B2B2B),
              ),

              const Spacer(),

              // ===========================
              // Profile Avatar
              // ===========================
              SizedBox(
                width: 50,
                height: 50,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Purple background circle
                    Positioned(
                      left: 6,
                      top: 5,
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          color: Color(0xff5A4FA0),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),

                    // Avatar
                    const CircleAvatar(
                      radius: 18,
                      backgroundColor: Color(0xff3A4376),
                      child: Icon(
                        Icons.person,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // ===========================
        // Body
        // ===========================
        Expanded(
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
            ),
            child: Container(
              width: double.infinity,
              color: const Color(0xff1E2554),
              padding: const EdgeInsets.fromLTRB(
                18,
                16,
                18,
                16,
              ),
              child: Column(
                children: [
                  const Text(
                    "GENERAL 10:00 AM TO 7:00 PM",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 14),

                  const CalendarCard(),

                  const SizedBox(height: 12),

                  const Expanded(
                    child: BirthdayCard(),
                  ),

                  const SizedBox(height: 12),

                  const Expanded(
                    child: AnniversaryCard(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}