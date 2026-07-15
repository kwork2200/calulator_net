import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'routes/app_pages.dart';
import 'utils/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'Calculator Pro',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            primaryColor: AppColors.primaryColor,
            scaffoldBackgroundColor: AppColors.backgroundColor,
            colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.primaryColor,
              foregroundColor: AppColors.whiteColor,
            ),
          ),
          initialRoute: AppPages.initial,
          getPages: AppPages.pages,
        );
      },
    );
  }
}


// import 'package:calulator_net_app/modules/bmi_calculator/widget/bmi_chart_for_adults_widget.dart';
// import 'package:calulator_net_app/modules/bmi_calculator/widget/bmi_chart_children_widget.dart';
// import 'package:calulator_net_app/modules/bmi_calculator/widget/bmi_information_widget.dart';
// import 'package:calulator_net_app/modules/bmi_calculator/widget/bmi_table_children_teens_widget.dart';
// import 'package:calulator_net_app/modules/bmi_calculator/widget/bmi_table_for_adults_widget.dart';
// import 'package:calulator_net_app/modules/bmi_calculator/widget/common/bmi_common_card.dart';
// import 'package:calulator_net_app/utils/app_colors.dart';
// import 'package:calulator_net_app/utils/app_dimensions.dart';
// import 'package:calulator_net_app/utils/app_font_size.dart';
// import 'package:calulator_net_app/utils/app_font_weights.dart';
// import 'package:calulator_net_app/utils/app_texts.dart';
// import 'package:calulator_net_app/widgets/common/common_text.dart';
// import 'package:calulator_net_app/widgets/common/common_title_text.dart';
// import 'package:calulator_net_app/widgets/components/spacing_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'bmi_calculator_controller.dart';
// import 'bmi_gauge_painter.dart';
//
// class BmiCalculatorScreen extends GetView<BmiCalculatorController> {
//   const BmiCalculatorScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backgroundColor,
//       appBar: AppBar(
//         backgroundColor: AppColors.primaryColor,
//         elevation: 0,
//         centerTitle: true,
//         title: CommonText(
//           text: 'BMI Calculator',
//           fontSize: AppFontSize.font20,
//           fontWeight: AppFontWeights.semiBold,
//           color: AppColors.whiteColor,
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(AppDimensions.paddingMedium),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildInputCard(),
//             Spacing.height(AppDimensions.spacingLarge),
//             Obx(() => controller.hasResult.value ? _buildResultCard() : const SizedBox.shrink()),
//             Spacing.height(20),
//             CommonText(
//               text: AppTexts.theBodyMassIndex,
//               fontSize: AppFontSize.fontSmall,
//               fontWeight: AppFontWeights.normal,
//               color: AppColors.black87,
//               softWrap: true,
//             ),
//             Spacing.height(20),
//             CommonTitleText(titleText: AppTexts.bmiIntroduction),
//             Spacing.height(10),
//             CommonText(
//               text: AppTexts.bmiIntroductionInFo,
//               fontSize: AppFontSize.fontSmall,
//               fontWeight: AppFontWeights.normal,
//               color: AppColors.black87,
//               softWrap: true,
//             ),
//             Spacing.height(25),
//             BmiTableForAdultsWidget(),
//             Spacing.height(25),
//             BmiChartForAdultsWidget(),
//             Spacing.height(25),
//             BmiTableChildrenTeensWidget(),
//             Spacing.height(25),
//             BmiChartChildrenWidget(),
//             Spacing.height(25),
//             BmiInformationWidget(),
//             Spacing.height(25),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInputCard() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.06),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildUnitTabs(),
//           const SizedBox(height: 16),
//           _buildAgeField(),
//           const SizedBox(height: 14),
//           _buildGenderSelector(),
//           const SizedBox(height: 14),
//           Obx(() {
//             switch (controller.unitSystem.value) {
//               case BmiUnitSystem.us:
//                 return _buildUsFields();
//               case BmiUnitSystem.metric:
//                 return _buildMetricFields();
//               case BmiUnitSystem.other:
//                 return _buildOtherFields();
//             }
//           }),
//           const SizedBox(height: 18),
//           Row(
//             children: [
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: controller.calculate,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.primaryColor,
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                   child: const Text(
//                     'Calculate',
//                     style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: OutlinedButton(
//                   onPressed: controller.clear,
//                   style: OutlinedButton.styleFrom(
//                     foregroundColor: Colors.grey.shade700,
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                     side: BorderSide(color: Colors.grey.shade400),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                   child: const Text(
//                     'Clear',
//                     style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildUnitTabs() {
//     return Obx(() {
//       final selected = controller.unitSystem.value;
//       Widget tab(String label, BmiUnitSystem system) {
//         final isSelected = selected == system;
//         return Expanded(
//           child: GestureDetector(
//             onTap: () => controller.changeUnitSystem(system),
//             child: Container(
//               alignment: Alignment.center,
//               padding: const EdgeInsets.symmetric(vertical: 10),
//               decoration: BoxDecoration(
//                 color: isSelected
//                     ? AppColors.primaryColor
//                     : Colors.grey.shade200,
//                 borderRadius: BorderRadius.circular(6),
//               ),
//               child: Text(
//                 label,
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: isSelected ? Colors.white : Colors.grey.shade700,
//                   fontWeight: FontWeight.w600,
//                   fontSize: 13,
//                 ),
//               ),
//             ),
//           ),
//         );
//       }
//
//       return Row(
//         children: [
//           tab('US Units', BmiUnitSystem.us),
//           const SizedBox(width: 8),
//           tab('Metric Units', BmiUnitSystem.metric),
//           const SizedBox(width: 8),
//           tab('Other Units', BmiUnitSystem.other),
//         ],
//       );
//     });
//   }
//
//   Widget _buildAgeField() {
//     return _labeledField(
//       label: 'Age',
//       trailing: 'ages: 2 - 120',
//       child: TextField(
//         controller: controller.ageController,
//         keyboardType: TextInputType.number,
//         decoration: _inputDecoration(),
//       ),
//     );
//   }
//
//   Widget _buildGenderSelector() {
//     return Obx(
//           () => Row(
//         children: [
//           const SizedBox(
//             width: 90,
//             child: Text(
//               'Gender',
//               style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
//             ),
//           ),
//           Expanded(
//             child: Row(
//               children: [
//                 Radio<BmiGender>(
//                   value: BmiGender.male,
//                   groupValue: controller.gender.value,
//                   activeColor: AppColors.primaryColor,
//                   onChanged: (v) => controller.changeGender(v!),
//                 ),
//                 const Text('Male'),
//                 const SizedBox(width: 12),
//                 Radio<BmiGender>(
//                   value: BmiGender.female,
//                   groupValue: controller.gender.value,
//                   activeColor: AppColors.primaryColor,
//                   onChanged: (v) => controller.changeGender(v!),
//                 ),
//                 const Text('Female'),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildUsFields() {
//     return Column(
//       children: [
//         _labeledField(
//           label: 'Height',
//           child: Row(
//             children: [
//               Expanded(
//                 child: TextField(
//                   controller: controller.feetController,
//                   keyboardType: TextInputType.number,
//                   decoration: _inputDecoration(suffix: 'ft'),
//                 ),
//               ),
//               const SizedBox(width: 8),
//               Expanded(
//                 child: TextField(
//                   controller: controller.inchController,
//                   keyboardType: TextInputType.number,
//                   decoration: _inputDecoration(suffix: 'in'),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 14),
//         _labeledField(
//           label: 'Weight',
//           child: TextField(
//             controller: controller.lbsController,
//             keyboardType: TextInputType.number,
//             decoration: _inputDecoration(suffix: 'lbs'),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildMetricFields() {
//     return Column(
//       children: [
//         _labeledField(
//           label: 'Height',
//           child: TextField(
//             controller: controller.cmController,
//             keyboardType: TextInputType.number,
//             decoration: _inputDecoration(suffix: 'cm'),
//           ),
//         ),
//         const SizedBox(height: 14),
//         _labeledField(
//           label: 'Weight',
//           child: TextField(
//             controller: controller.kgController,
//             keyboardType: TextInputType.number,
//             decoration: _inputDecoration(suffix: 'kg'),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildOtherFields() {
//     return Obx(
//           () => Column(
//         children: [
//           _labeledField(
//             label: 'Height',
//             child: Row(
//               children: [
//                 Expanded(
//                   flex: 2,
//                   child: TextField(
//                     controller: controller.otherHeightController,
//                     keyboardType: TextInputType.number,
//                     decoration: _inputDecoration(),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: DropdownButtonFormField<BmiHeightUnit>(
//                     value: controller.otherHeightUnit.value,
//                     decoration: _inputDecoration(),
//                     items: const [
//                       DropdownMenuItem(
//                         value: BmiHeightUnit.m,
//                         child: Text('m'),
//                       ),
//                       DropdownMenuItem(
//                         value: BmiHeightUnit.cm,
//                         child: Text('cm'),
//                       ),
//                       DropdownMenuItem(
//                         value: BmiHeightUnit.inch,
//                         child: Text('in'),
//                       ),
//                     ],
//                     onChanged: (v) => controller.otherHeightUnit.value = v!,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 14),
//           _labeledField(
//             label: 'Weight',
//             child: Row(
//               children: [
//                 Expanded(
//                   flex: 2,
//                   child: TextField(
//                     controller: controller.otherWeightController,
//                     keyboardType: TextInputType.number,
//                     decoration: _inputDecoration(),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: DropdownButtonFormField<BmiWeightUnit>(
//                     value: controller.otherWeightUnit.value,
//                     decoration: _inputDecoration(),
//                     items: const [
//                       DropdownMenuItem(
//                         value: BmiWeightUnit.kg,
//                         child: Text('kg'),
//                       ),
//                       DropdownMenuItem(
//                         value: BmiWeightUnit.lb,
//                         child: Text('lb'),
//                       ),
//                       DropdownMenuItem(
//                         value: BmiWeightUnit.stone,
//                         child: Text('stone'),
//                       ),
//                     ],
//                     onChanged: (v) => controller.otherWeightUnit.value = v!,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _labeledField({
//     required String label,
//     required Widget child,
//     String? trailing,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Text(
//               label,
//               style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
//             ),
//             if (trailing != null) ...[
//               const SizedBox(width: 8),
//               Text(
//                 trailing,
//                 style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
//               ),
//             ],
//           ],
//         ),
//         const SizedBox(height: 6),
//         child,
//       ],
//     );
//   }
//
//   InputDecoration _inputDecoration({String? suffix}) {
//     return InputDecoration(
//       suffixText: suffix,
//       isDense: true,
//       contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(6),
//         borderSide: BorderSide(color: Colors.grey.shade300),
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(6),
//         borderSide: BorderSide(color: Colors.grey.shade300),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(6),
//         borderSide: BorderSide(color: AppColors.primaryColor),
//       ),
//     );
//   }
//
//   Widget _buildResultCard() {
//     return Obx(() {
//       final bmi = controller.bmiValue.value;
//       final category = controller.simplifiedCategoryFor(bmi);
//
//       return Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.06),
//               blurRadius: 10,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
//               decoration: BoxDecoration(
//                 color: AppColors.primaryColor,
//                 borderRadius: BorderRadius.circular(6),
//               ),
//               child: const Text(
//                 'Result',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.w600,
//                   fontSize: 15,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 12),
//             RichText(
//               text: TextSpan(
//                 style: const TextStyle(
//                   color: Colors.black87,
//                   fontSize: 17,
//                   fontWeight: FontWeight.w700,
//                 ),
//                 children: [
//                   TextSpan(text: 'BMI = ${bmi.toStringAsFixed(1)} kg/m²   '),
//                   TextSpan(
//                     text: '($category)',
//                     style: const TextStyle(
//                       color: Colors.green,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 10),
//             Center(
//               child: SizedBox(
//                 width: 240,
//                 height: 130,
//                 child: CustomPaint(painter: BmiGaugePainter(bmi: bmi)),
//               ),
//             ),
//             Center(
//               child: Text(
//                 'BMI = ${bmi.toStringAsFixed(1)}',
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w700,
//                   fontSize: 16,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 12),
//             _statRow('Healthy BMI range', controller.healthyBmiRangeText.value),
//             _statRow(
//               'Healthy weight for the height',
//               controller.healthyWeightRange.value,
//             ),
//             _statRow('BMI Prime', controller.bmiPrime.value.toStringAsFixed(2)),
//             _statRow(
//               'Ponderal Index',
//               '${controller.ponderalIndex.value.toStringAsFixed(1)} kg/m³',
//             ),
//           ],
//         ),
//       );
//     });
//   }
//
//   Widget _statRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text('•  ', style: TextStyle(fontSize: 14)),
//           Expanded(
//             child: RichText(
//               text: TextSpan(
//                 style: const TextStyle(color: Colors.black87, fontSize: 14),
//                 children: [
//                   TextSpan(text: '$label: '),
//                   TextSpan(
//                     text: value,
//                     style: const TextStyle(fontWeight: FontWeight.w600),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
// }
