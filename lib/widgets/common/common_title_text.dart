import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_constants.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:flutter/material.dart';

class CommonTitleText extends StatelessWidget {
  final String titleText;

  const CommonTitleText({super.key, required this.titleText});

  @override
  Widget build(BuildContext context) {
    return CommonText(
      text: titleText,
      fontSize: AppConstants.isWeb ? 8 : AppFontSize.font16,
      fontWeight: AppFontWeights.black,
      color: AppColors.primaryColor,
      softWrap: true,
    );
  }
}