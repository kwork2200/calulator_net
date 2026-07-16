import 'package:calulator_net_app/modules/home/model/calculator_item_model.dart';
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_constants.dart';
import 'package:calulator_net_app/utils/app_dimensions.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/components/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCalculatorCard extends StatelessWidget {
  final CalculatorItemModel item;
  final VoidCallback onTap;

  const CustomCalculatorCard({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.all(AppConstants.isWeb ? 16 : AppDimensions.paddingMedium),
        decoration: BoxDecoration(
          color: AppColors.backgroundColor,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey400,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(AppConstants.isWeb ? 7 : AppDimensions.paddingSmall),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withOpacity(.12),
                borderRadius: BorderRadius.circular(
                  AppDimensions.radiusSmall,
                ),
              ),
              child: Icon(
                item.icon,
                color: AppColors.primaryColor,
                size: AppConstants.isWeb ? 35 : AppDimensions.iconMedium + 6.sp,
              ),
            ),
            Spacing.width(AppConstants.isWeb ? 05 : AppDimensions.spacingXLarge),
            Expanded(
              child: CommonText(
                text: item.title,
                fontSize: AppConstants.isWeb ? 7 :  AppFontSize.font16,
                fontWeight: AppFontWeights.medium,
                color: AppColors.primaryColor,
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: AppConstants.isWeb ? 35 : AppDimensions.iconMedium,
              color: AppColors.primaryColor,
            ).animate(onPlay: (controller) => controller.repeat()).moveX(begin: 0, end: 4, duration: 700.ms,
            ),
          ],
        ),
      ),
    ).animate(target: 1).scale(begin: const Offset(.95, .95), end: const Offset(1, 1), duration: 250.ms,
    );
  }
}
