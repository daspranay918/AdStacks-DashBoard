import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarCard extends StatefulWidget {
  const CalendarCard({super.key});

  @override
  State<CalendarCard> createState() => _CalendarCardState();
}

class _CalendarCardState extends State<CalendarCard> {
  DateTime _focusedDay = DateTime(2023, 10, 1);
  DateTime? _selectedDay = DateTime(2023, 10, 27);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;

        final bool isMobile = availableWidth < 300;
        final bool isTablet = availableWidth >= 300 && availableWidth < 340;

        final double cardHeight = isMobile
            ? 170
            : isTablet
                ? 175
                : 180;

        return SizedBox(
          width: double.infinity,
          height: cardHeight,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 6,
              vertical: 2,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: TableCalendar(
              firstDay: DateTime(2020),
              lastDay: DateTime(2035),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(day, _selectedDay),

              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              },

              calendarFormat: CalendarFormat.month,

              availableCalendarFormats: const {
                CalendarFormat.month: 'Month',
              },

              rowHeight: isMobile ? 18 : 20,
              daysOfWeekHeight: isMobile ? 10 : 12,

              headerStyle: HeaderStyle(
                titleCentered: true,
                formatButtonVisible: false,
                leftChevronVisible: true,
                rightChevronVisible: true,

                leftChevronIcon: Icon(
                  Icons.chevron_left,
                  size: isMobile ? 14 : 16,
                  color: Colors.black87,
                ),

                rightChevronIcon: Icon(
                  Icons.chevron_right,
                  size: isMobile ? 14 : 16,
                  color: Colors.black87,
                ),

                headerPadding: const EdgeInsets.only(bottom: 4),

                titleTextStyle: TextStyle(
                  fontSize: isMobile ? 10 : 11,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),

              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: TextStyle(
                  fontSize: isMobile ? 7 : 8,
                  color: Colors.black54,
                  fontWeight: FontWeight.w600,
                ),
                weekendStyle: TextStyle(
                  fontSize: isMobile ? 7 : 8,
                  color: Colors.black54,
                  fontWeight: FontWeight.w600,
                ),
              ),

              calendarStyle: CalendarStyle(
                outsideDaysVisible: true,
                cellMargin: const EdgeInsets.all(1),
                tablePadding: EdgeInsets.zero,

                defaultTextStyle: TextStyle(
                  fontSize: isMobile ? 8 : 9,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),

                weekendTextStyle: TextStyle(
                  fontSize: isMobile ? 8 : 9,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),

                outsideTextStyle: TextStyle(
                  fontSize: isMobile ? 8 : 9,
                  color: Colors.grey,
                ),

                selectedTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: isMobile ? 8 : 9,
                  fontWeight: FontWeight.w600,
                ),

                todayTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: isMobile ? 8 : 9,
                  fontWeight: FontWeight.w600,
                ),

                selectedDecoration: const BoxDecoration(
                  color: Color(0xff7B61FF),
                  shape: BoxShape.circle,
                ),

                todayDecoration: const BoxDecoration(
                  color: Color(0xff7B61FF),
                  shape: BoxShape.circle,
                ),

                defaultDecoration: const BoxDecoration(
                  shape: BoxShape.circle,
                ),

                weekendDecoration: const BoxDecoration(
                  shape: BoxShape.circle,
                ),

                outsideDecoration: const BoxDecoration(
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}