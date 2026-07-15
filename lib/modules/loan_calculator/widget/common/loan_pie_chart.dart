import 'dart:math' as math;
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_dimensions.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonPieChart extends StatelessWidget {
  final double principal;
  final double interest;
  final double size;

  const CommonPieChart({
    super.key,
    required this.principal,
    required this.interest,
    this.size = 110,
  });

  @override
  Widget build(BuildContext context) {
    final total = principal + interest;
    final principalPercent = total <= 0 ? 0.0 : (principal / total * 100);
    final interestPercent = total <= 0 ? 0.0 : (interest / total * 100);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: size.r,
          width: size.r,
          child: CustomPaint(
            painter: _PieChartPainter(
              principal: principal,
              interest: interest,
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CommonText(
                    text: "${principalPercent.toStringAsFixed(0)}%",
                    fontSize: AppFontSize.font14,
                    fontWeight: AppFontWeights.extraBold,
                    color: AppColors.cardBlue,
                  ),
                  CommonText(
                    text: "${interestPercent.toStringAsFixed(0)}%",
                    fontSize: AppFontSize.font14,
                    fontWeight: AppFontWeights.extraBold,
                    color: AppColors.infoGreen,
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: AppDimensions.spacingLarge),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _legendRow(AppColors.cardBlue, AppTexts.principal, principalPercent),
            SizedBox(height: AppDimensions.spacingSmall),
            _legendRow(AppColors.infoGreen, AppTexts.interest, interestPercent),
          ],
        ),
      ],
    );
  }

  Widget _legendRow(Color color, String label, double percentage) {
    return Row(
      children: [
        Container(
          width: 18.w,
          height: 12.w,
          decoration: BoxDecoration(color: color, shape: BoxShape.rectangle,borderRadius: BorderRadius.all(Radius.circular(2.r))),
        ),
        SizedBox(width: AppDimensions.spacingLarge),
        CommonText(
          text: label,
          fontSize: AppFontSize.fontSmall,
          color: AppColors.black87,
          fontWeight: AppFontWeights.semiBold,
        ),
        CommonText(
          text: " (${percentage.toStringAsFixed(0)}%)",
          fontSize: AppFontSize.fontSmall,
          color: AppColors.black87,
          fontWeight: AppFontWeights.semiBold,
        ),
      ],
    );
  }
}

class _PieChartPainter extends CustomPainter {
  final double principal;
  final double interest;

  _PieChartPainter({required this.principal, required this.interest});

  @override
  void paint(Canvas canvas, Size size) {
    final total = principal + interest;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    if (total <= 0) {
      final paint = Paint()..color = AppColors.grey300;
      canvas.drawCircle(center, radius, paint);
      return;
    }

    final principalSweep = (principal / total) * 2 * math.pi;
    final interestSweep = (interest / total) * 2 * math.pi;

    final principalPaint = Paint()..color = AppColors.cardBlue;
    final interestPaint = Paint()..color = AppColors.infoGreen;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      principalSweep,
      true,
      principalPaint,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2 + principalSweep,
      interestSweep,
      true,
      interestPaint,
    );

    final holePaint = Paint()..color = AppColors.whiteColor;
    canvas.drawCircle(center, radius * 0.55, holePaint);
  }

  @override
  bool shouldRepaint(covariant _PieChartPainter oldDelegate) {
    return oldDelegate.principal != principal || oldDelegate.interest != interest;
  }
}