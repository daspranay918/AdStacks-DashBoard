import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PerformanceCard extends StatelessWidget {
  const PerformanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      padding: const EdgeInsets.fromLTRB(24, 22, 24, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final isSmall = constraints.maxWidth < 450;

              if (!isSmall) {
                return Row(
                  children: [
                    const Text(
                      "Over All Performance\nThe Years",
                      style: TextStyle(
                        color: Color(0xff1D2554),
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        height: 1.3,
                      ),
                    ),

                    const Spacer(),

                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: const BoxDecoration(
                            color: Color(0xffFF6B9A),
                            shape: BoxShape.circle,
                          ),
                        ),

                        const SizedBox(width: 6),

                        const Text(
                          "Pending Done",
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xff777D9A),
                          ),
                        ),

                        const SizedBox(width: 18),

                        Container(
                          width: 12,
                          height: 12,
                          decoration: const BoxDecoration(
                            color: Color(0xff6C63FF),
                            shape: BoxShape.circle,
                          ),
                        ),

                        const SizedBox(width: 6),

                        const Text(
                          "Project Done",
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xff777D9A),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Over All Performance\nThe Years",
                    style: TextStyle(
                      color: Color(0xff1D2554),
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),

                  const SizedBox(height: 14),

                  Wrap(
                    spacing: 18,
                    runSpacing: 8,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: Color(0xffFF6B9A),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            "Pending Done",
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xff777D9A),
                            ),
                          ),
                        ],
                      ),

                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: Color(0xff6C63FF),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            "Project Done",
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xff777D9A),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 22),

          Expanded(
            child: LineChart(
              LineChartData(
                minX: 0,
                maxX: 5,
                minY: 0,
                maxY: 100,

                borderData: FlBorderData(show: false),

                gridData: FlGridData(
                  drawVerticalLine: false,
                  horizontalInterval: 20,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: const Color(0xffECEFFC),
                      strokeWidth: 1,
                    );
                  },
                ),

                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(),
                  rightTitles: const AxisTitles(),

                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      reservedSize: 28,
                      showTitles: true,
                      interval: 20,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toInt().toString(),
                          style: const TextStyle(
                            fontSize: 10,
                            color: Color(0xff9CA3C5),
                          ),
                        );
                      },
                    ),
                  ),

                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 26,
                      getTitlesWidget: (value, meta) {
                        const years = [
                          "2015",
                          "2016",
                          "2017",
                          "2018",
                          "2019",
                          "2020",
                        ];

                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            years[value.toInt()],
                            style: const TextStyle(
                              fontSize: 10,
                              color: Color(0xff9CA3C5),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                lineTouchData: LineTouchData(
                  handleBuiltInTouches: true,
                  touchTooltipData: LineTouchTooltipData(
                    // tooltipRoundedRadius: 12,
                    tooltipPadding: const EdgeInsets.all(10),
                    tooltipMargin: 10,
                    getTooltipColor: (_) => const Color(0xff6C63FF),
                    getTooltipItems: (touchedSpots) {
                      return touchedSpots.map((spot) {
                        return LineTooltipItem(
                          "2023\n${spot.y.toInt()}",
                          const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 11,
                          ),
                        );
                      }).toList();
                    },
                  ),
                ),

                lineBarsData: [
                  /// Pink Line
                  LineChartBarData(
                    isCurved: true,
                    barWidth: 3,
                    color: const Color(0xffFF6B9A),
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(show: false),
                    spots: const [
                      FlSpot(0, 18),
                      FlSpot(1, 35),
                      FlSpot(2, 28),
                      FlSpot(3, 60),
                      FlSpot(4, 48),
                      FlSpot(5, 82),
                    ],
                  ),

                  /// Purple Line
                  LineChartBarData(
                    isCurved: true,
                    barWidth: 3,
                    color: const Color(0xff6C63FF),
                    isStrokeCapRound: true,

                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, bar, index) {
                        if (index == 3) {
                          return FlDotCirclePainter(
                            radius: 5,
                            color: const Color(0xff6C63FF),
                            strokeWidth: 3,
                            strokeColor: Colors.white,
                          );
                        }

                        return FlDotCirclePainter(
                          radius: 0,
                          color: Colors.transparent,
                          strokeWidth: 0,
                        );
                      },
                    ),

                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          const Color(0xff6C63FF).withValues(alpha: 71),
                          const Color(0xff6C63FF).withValues(alpha: 5),
                        ],
                      ),
                    ),

                    spots: const [
                      FlSpot(0, 25),
                      FlSpot(1, 52),
                      FlSpot(2, 45),
                      FlSpot(3, 72),
                      FlSpot(4, 60),
                      FlSpot(5, 95),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
