import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_constants.dart';
import 'package:calulator_net_app/utils/app_dimensions.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InstructionBanner extends StatelessWidget {
  const InstructionBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: AppConstants.isWeb ? 8 : 12.0.h, horizontal: 16.0.w),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withOpacity(0.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor,
            blurRadius: 1,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.arrow_drop_down_circle,
            color: AppColors.whiteColor,
            size: AppConstants.isWeb ? 35 : AppDimensions.iconLarge,
          ),
          SizedBox(width: 12.0),
          Flexible(
            child: CommonText(
              text: AppTexts.modifyTheValues,
              color: AppColors.whiteColor,
              fontSize: AppConstants.isWeb ? 6 : AppFontSize.fontSmall,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.start,
              softWrap: true,
            ),
          ),
        ],
      ),
    );
  }
}
