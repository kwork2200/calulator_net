import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_constants.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SuffixLabelWidget extends StatelessWidget {
  final String text;

  const SuffixLabelWidget({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: AppConstants.isWeb ? 8 :12.w),
      child: Center(
        widthFactor: 1,
        child: CommonText(
          text: text,
          color: AppColors.grey700,
          fontSize: AppConstants.isWeb ? 4 : AppFontSize.fontSmall,
        ),
      ),
    );
  }
}