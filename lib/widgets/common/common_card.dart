import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonCard extends StatelessWidget {
  final Widget child;
  final Color? color;
  final bool hasShadow;
  final EdgeInsetsGeometry? padding;

  const CommonCard({
    super.key,
    required this.child,
    this.padding,
    this.color,
    this.hasShadow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding ?? EdgeInsets.all(AppConstants.isWeb ? 25 : 16.r),
      decoration: BoxDecoration(
        color: color ?? AppColors.whiteColor,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: hasShadow
            ? [
                BoxShadow(
                  color: AppColors.grey400,
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: child,
    );
  }
}
