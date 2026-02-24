import 'package:flutter/material.dart';
import 'package:kowork/utils/gradient_text.dart';
import '../../../../constant/app_theme.dart';

class LeadsOverview extends StatelessWidget {
  const LeadsOverview({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Row(
              children: [
                Text(
                  "All Leads",
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                GradientText(
                  "View all",
                  style: AppTextStyles.label.copyWith(

                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text("Overview of leads", style: AppTextStyles.small),
            const SizedBox(height: 14),

            /// WEEK
            Row(
              children: const [
                Text("This week"),
                SizedBox(width: 4),
                Icon(Icons.keyboard_arrow_down_rounded, size: 18),
              ],
            ),

            const SizedBox(height: 6),

            /// TOTAL
            Text(
              "12,3K",
              style: AppTextStyles.heading.copyWith(
                fontSize: 34,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 18),

            /// CHART + LEGEND
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: SizedBox(
                    height: 140,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: _bars.map((b) => _bar(b)).toList(),
                    ),
                  ),
                ),
                const SizedBox(width: 18),

                /// LEGEND
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    _Legend(
                      color: Color(0xFFF7C948),
                      label: "New",
                      value: "2,3K",
                      growth: "+11.4%",
                    ),
                    SizedBox(height: 14),
                    _Legend(
                      color: Color(0xFFE26BD5),
                      label: "Interested",
                      value: "1,6K",
                      growth: "+4.0%",
                    ),
                    SizedBox(height: 14),
                    _Legend(
                      color: Color(0xFF8B8CF6),
                      label: "Positive Close",
                      value: "1,1K",
                      growth: "+7.0%",
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static const List<List<double>> _bars = [
    [30, 20, 25],
    [10, 60, 20],
    [70, 10, 15],
    [20, 30, 40],
    [55, 15, 35],
    [25, 10, 8],
  ];

  Widget _bar(List<double> values) {
    const trackHeight = 120.0;
    const width = 14.0;
    const radius = 14.0;
    const whiteCapHeight = 6.0;

    final maxTotal = _bars
        .map((e) => e.reduce((a, b) => a + b))
        .reduce((a, b) => a > b ? a : b);

    final total = values.reduce((a, b) => a + b);
    final columnHeight = trackHeight * (total / maxTotal);

    final yellowH = columnHeight * values[0] / total;
    final pinkH   = columnHeight * values[1] / total;
    final blueH   = columnHeight - yellowH - pinkH;

    // amount of overlap
    const overlap = 6.0;

    return SizedBox(
      width: 20,
      height: trackHeight,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [

          /// GREY BACKGROUND TRACK
          CustomPaint(
            size: const Size(width, trackHeight),
            painter: _StripedSegmentPainter(
              color: Colors.grey.withValues(alpha: .18),
              topRadius: radius,
              bottomRadius: radius,
            ),
          ),

          /// OVERLAPPING STACK
          Positioned(
            bottom: 0,
            child: SizedBox(
              width: width,
              height: columnHeight + whiteCapHeight,
              child: Stack(
                clipBehavior: Clip.none,
                children: [

                  /// YELLOW (base)
                  Positioned(
                    bottom: 0,
                    child: _segment(
                      height: yellowH,
                      color: const Color(0xFFF7C948),
                      topRadius: radius,
                    ),
                  ),

                  /// PINK (overlaps yellow)
                  Positioned(
                    bottom: yellowH - overlap,
                    child: _segment(
                      height: pinkH + overlap,
                      color: const Color(0xFFE26BD5),
                      topRadius: radius,
                    ),
                  ),

                  /// BLUE (overlaps pink)
                  Positioned(
                    bottom: yellowH + pinkH - overlap * 2,
                    child: _segment(
                      height: blueH + overlap,
                      color: const Color(0xFF8B8CF6),
                      topRadius: radius,
                    ),
                  ),

                  /// WHITE CAP (overlaps blue)
                  Positioned(
                    bottom: yellowH + pinkH + blueH - overlap * 3,
                    child: _segment(
                      height: whiteCapHeight + overlap,
                      color: Colors.white,
                      topRadius: radius,
                    ),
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

class _StripedSegmentPainter extends CustomPainter {
  final Color color;
  final double topRadius;
  final double bottomRadius;

  _StripedSegmentPainter({
    required this.color,
    this.topRadius = 0,
    this.bottomRadius = 0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    final rrect = RRect.fromRectAndCorners(
      rect,
      topLeft: Radius.circular(topRadius),
      topRight: Radius.circular(topRadius),
      bottomLeft: Radius.circular(bottomRadius),
      bottomRight: Radius.circular(bottomRadius),
    );

    final fill = Paint()..color = color;
    canvas.drawRRect(rrect, fill);

    final stripe = Paint()
      ..color = Colors.white.withValues(alpha: .25)
      ..strokeWidth = 1;

    canvas.save();
    canvas.clipRRect(rrect);

    for (double x = 0; x < size.width; x += 3) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        stripe,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

Widget _segment({
  required double height,
  required Color color,
  double topRadius = 0,
}) {
  return CustomPaint(
    size: Size(14, height),
    painter: _StripedSegmentPainter(
      color: color,
      topRadius: topRadius,
    ),
  );
}
/// LEGEND
class _Legend extends StatelessWidget {
  final Color color;
  final String label;
  final String value;
  final String growth;

  const _Legend({
    required this.color,
    required this.label,
    required this.value,
    required this.growth,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppTextStyles.small),
            Row(
              children: [
                Text(
                  value,
                  style: AppTextStyles.subBody.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: .15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    growth,
                    style: const TextStyle(
                      color: Colors.green,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            )
          ],
        )
      ],
    );
  }
}