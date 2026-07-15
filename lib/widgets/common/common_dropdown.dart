import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_dimensions.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonDropdown extends StatelessWidget {
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final String? label;

  const CommonDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
        border: Border.all(color: AppColors.grey400),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: Icon(Icons.keyboard_arrow_down, color: AppColors.grey600),
          style: TextStyle(
            fontSize: AppFontSize.font14,
            color: AppColors.blackColor,
            fontWeight: FontWeight.w600,
          ),
          items: items.map(
                (e) => DropdownMenuItem<String>(
              value: e,
              child: CommonText(
                text: e,
                color: AppColors.primaryColor,
                fontSize: AppFontSize.fontSmall,
                fontWeight: value == e
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}