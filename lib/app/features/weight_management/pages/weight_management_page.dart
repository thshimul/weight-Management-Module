
import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/programme_topic.dart';
import '../models/weight_management_intro.dart';
import '../data/programme_topics.dart';
import '../widgets/appbar.dart';
import 'habit_tracker_root_page.dart';
import 'programme_topic_details_page.dart';

class WeightManagementPage extends StatelessWidget {
  const WeightManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    final introData = WeightManagementIntro(
      title: 'Welcome to the Weight Management Programme',
      description:
      'This programme is designed to support sustainable weight loss, '
          'improve diabetes control, and help you build long-term healthy habits.',
      focusAreas: [
        'Low-carbohydrate eating',
        'Behaviour change',
        'Physical activity',
        'Medication when needed',
        'Circadian rhythm alignment',
        'Emotional and mindset support',
      ],
      suitableFor: const [],
    );

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: commonAppBar(
        context,
        title: 'Weight Management',
        yes: false,
      ),

      floatingActionButton: Material(
        color: Colors.transparent,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const HabitTrackerRootPage(),
              ),
            );
          },
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 1.0, end: 1.0),
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            builder: (context, scale, child) {
              return Transform.scale(scale: scale, child: child);
            },
            child: Container(
              width: 90.w,
              height: 60.w,
              decoration: BoxDecoration(
                color: primaryColorLight,
                borderRadius: BorderRadius.circular(14.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/tracker.svg',
                      width: 32.w,
                      height: 32.w,
                    ),
                    SizedBox(height: 3.h,),
                    TextWidgetLexend(
                      text: "Habit Trackers",
                      fontSize: 8.sp,
                      weight: FontWeight.w500,
                      color: primaryColor,
                      align: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,


      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            titleChip(
              text: introData.title,
            ),


            SizedBox(height: 20.h),

            TextWidgetLexend(
              text: introData.description,
              align: TextAlign.center,
              fontSize: 16.sp,
              weight: FontWeight.w400,
              height: 1.6,
              color: black,
            ),




            SizedBox(height: 20.h),
            ...introData.focusAreas.map(_pillItem),

            SizedBox(height: 20.h),

    _orangeChipWithInfoCard(
    chipText: 'Evidence:',
    infoText:
    'Structured lifestyle programmes reduce HbA1c by '
    '5.5–11 mmol/mol and help 5–10% weight loss '
    '(NICE, ADA, Look AHEAD).',
    ),


    SizedBox(height: 20.h),

            _orangeChipWithInfoCard(
              chipText: 'Message:',
              infoText:
              '“You are not here to be perfect. You are here to take consistent steps.”',
            ),

            SizedBox(height: 20.h),

    _orangeChipWithInfoCard(
    chipText: 'Questions For You:',
    infoText:
    '• What does better health mean to you?\n'
    '• How will life improve if your diabetes is under better control?',
    ),


             SizedBox(height: 40.h),
            titleChip(
              text: 'WHO BENEFITS FROM WEIGHT MANAGEMENT MODULE?',
            ),

            SizedBox(height: 20.h),
            /// ---------- SUITABLE FOR ----------
            _sectionHeader('This Programme Is Suitable For:'),
            SizedBox(height: 20.h),

            _pillItemRich([
              const TextSpan(text: 'Individuals with a BMI of '),
              const TextSpan(
                text: '30 or above',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ]),
            _pillItemRich([
              const TextSpan(text: 'Individuals with a BMI of '),
              const TextSpan(
                text: '27–29.9',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const TextSpan(text: ' who have additional risk factors'),
            ]),
            _pillItemRich([
              const TextSpan(text: 'Individuals with '),
              const TextSpan(
                text: 'type 2 diabetes',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ]),
            _pillItemRich([
              const TextSpan(text: 'Individuals with '),
              const TextSpan(
                text: 'high blood pressure',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ]),
            _pillItemRich([
              const TextSpan(text: 'Individuals with '),
              const TextSpan(
                text: 'high cholesterol',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ]),
            _pillItemRich([
              const TextSpan(text: 'Individuals with '),
              const TextSpan(
                text: 'prediabetes',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ]),
            _pillItemRich([
              const TextSpan(text: 'Individuals with '),
              const TextSpan(
                text: 'fatty liver disease',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ]),
            _pillItemRich([
              const TextSpan(text: 'Individuals with '),
              const TextSpan(
                text: 'polycystic ovary syndrome (PCOS)',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ]),

            SizedBox(height: 20.h),
            _orangeChipWithInfoCard(
              chipText: 'Evidence:',
              infoText:
              'A 5% weight reduction improves glucose, liver fat, and BP (NICE NG28).',
            ),
            SizedBox(height: 20.h),
            _orangeChipWithInfoCard(
              chipText: 'Tip:',
              infoText:
              '“Even small amounts of weight loss can transform your health.”',
            ),
            SizedBox(height: 40.h),

            titleChip(
              text: 'THE PROGRAMME',
            ),
            SizedBox(height: 20.h),

            ...programmeTopics.map(
                  (ProgrammeTopic topic) => Container(
                margin: EdgeInsets.only(bottom: 20.h),
                padding:
                EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(30.r),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF000000).withOpacity(0.10),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: TextWidgetLexend(
                    text: topic.title,
                    fontSize: 14.sp,
                    weight: FontWeight.w600,
                    color: black,
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ProgrammeTopicDetailsPage(topic: topic),
                      ),
                    );
                  },
                ),
              ),
            ),

            SizedBox(height: 60.h),
          ],
        ),
      ),
    );
  }

  /// ================= HELPERS =================
  Widget titleChip({
    required String text,
  }) {
    return Center(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(color: primaryColor),
          color: primaryColorLight,
        ),
        child: Column(
          children: [
            Column(
              children: [
                TextWidgetLexend(
                  text: text,
                  fontSize: 18.sp,
                  weight: FontWeight.w600,
                  color: primaryColor,
                  align: TextAlign.center,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Align(
      alignment: Alignment.center,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: persianGreen,
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: TextWidgetLexend(
          text: title,
          fontSize: 14.sp,
          weight: FontWeight.w600,
          color: white,
        ),
      ),
    );
  }

  Widget _pillItem(String text) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: primaryColor),
        color: white,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [

          Container(
            width: 20.w,
            height: 20.w,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: persianGreen,
            ),
            child: Center(
              child: Icon(
                Icons.check,
                size: 14.sp,
                color: white,
              ),
            ),
          ),

          SizedBox(width: 16.w),

          Expanded(
            child: TextWidgetLexend(
              text: text,
              fontSize: 14.sp,
              weight: FontWeight.w400,
              color: black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _pillItemRich(List<TextSpan> spans) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: primaryColor),
        color: white,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: 14.w,
            height: 14.w,
            margin: EdgeInsets.only(top: 4.h),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: persianGreen,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.lexend(
                  textStyle: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w300,
                    color: black,
                    height: 1.5,
                  ),
                ),
                children: spans,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _orangeChipWithInfoCard({
    required String chipText,
    required String infoText,
  }) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        /// INFO CARD
        Container(
          margin: EdgeInsets.only(top: 14.h),
          padding: EdgeInsets.fromLTRB(16.w, 26.h, 16.w, 16.h),
          decoration: BoxDecoration(
            color: greyF5,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: TextWidgetLexend(
            text: infoText,
            fontSize: 14.sp,
            weight: FontWeight.w400,
            color: black,
            align: TextAlign.center,
            height: 1.5,
          ),
        ),

        /// ORANGE CHIP (OVERLAY)
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: 20.w,
            vertical: 6.h,
          ),
          decoration: BoxDecoration(
            color: orange,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: TextWidgetLexend(
            text: chipText,
            fontSize: 12.sp,
            weight: FontWeight.w600,
            color: white,
          ),
        ),
      ],
    );
  }


  Widget _questionItem(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: TextWidgetLexend(
        text: '• $text',
        fontSize: 13.sp,
        weight: FontWeight.w400,
        color: black,
        height: 1.5,
      ),
    );
  }
}

/// ================= TEXT WIDGET =================

class TextWidgetLexend extends StatelessWidget {
  final String? text;
  final Color? color;
  final double? fontSize;
  final FontWeight? weight;
  final TextAlign? align;
  final double? height;

  const TextWidgetLexend({
    super.key,
    this.text,
    this.color,
    this.fontSize,
    this.weight,
    this.align,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? '',
      textAlign: align,
      style: GoogleFonts.lexend(
        textStyle: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: weight,
          height: height,
        ),
      ),
    );
  }
}

/// ================= COLORS =================

const Color primaryColor = Color(0xFF5C0091);
const Color primaryColorLight = Color(0xFFFEEAFE);
const Color persianGreen = Color(0xFF00A99D);
const Color backgroundColor = Color(0xFFF8F9FD);
const Color white = Colors.white;
const Color black = Colors.black;
const Color green = Color(0xFF93C47D);
const Color grey10 = Color(0xFF101828);
const Color greyFA = Color(0xFFFAFAFA);
const Color greyF5 = Color(0xFFF5F5F5);
const Color orange = Color(0xFFFF6900);


// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import '../models/programme_topic.dart';
// import '../models/weight_management_intro.dart';
// import '../data/programme_topics.dart';
// import '../widgets/appbar.dart';
// import 'habit_tracker_root_page.dart';
// import 'habit_trackers_page.dart';
// import 'programme_topic_details_page.dart';
//
// class WeightManagementPage extends StatelessWidget {
//   const WeightManagementPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final introData = WeightManagementIntro(
//       title: 'Welcome to the Weight Management Programme',
//       description:
//       'This programme is designed to support sustainable weight loss, improve diabetes control, and help you build long-term healthy habits.',
//       focusAreas: [
//         'Low-carbohydrate nutrition',
//         'Behaviour and lifestyle change',
//         'Physical activity',
//         'Medication support, when appropriate',
//         'Circadian rhythm and sleep alignment',
//         'Emotional wellbeing and mindset support',
//       ],
//       suitableFor: const [],
//     );
//
//     return Scaffold(
//       backgroundColor: backgroundColor,
//
//
//       appBar: commonAppBar(
//         context,
//         title: "Weight Management",
//         yes: false
//       ),
//       floatingActionButton: Material(
//         color: Colors.transparent, // ✅ required Material ancestor
//         child: GestureDetector(
//           behavior: HitTestBehavior.opaque,
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (_) => const HabitTrackerRootPage(),
//               ),
//             );
//           },
//           child: TweenAnimationBuilder<double>(
//             tween: Tween(begin: 1.0, end: 1.0),
//             duration: const Duration(milliseconds: 200),
//             curve: Curves.easeOut,
//             builder: (context, scale, child) {
//               return Transform.scale(
//                 scale: scale,
//                 child: child,
//               );
//             },
//             child: Container(
//               width: 60.w,
//               height: 60.w,
//               decoration: BoxDecoration(
//                 color: primaryColorLight,
//                 borderRadius: BorderRadius.circular(14.r),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.12),
//                     blurRadius: 12,
//                     offset: const Offset(0, 6),
//                   ),
//                 ],
//               ),
//               child: Center(
//                 child: SvgPicture.asset(
//                   'assets/tracker.svg',
//                   width: 32.w,
//                   height: 32.w,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//
//       floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
//
//
//       body: SingleChildScrollView(
//         padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 16.h),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// ---------------- WELCOME CHIP ----------------
//             Center(
//               child: Container(
//                 padding:
//                 EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(30.r),
//                   border: Border.all(color: primaryColor),
//                   color: primaryColorLight,
//                 ),
//                 child: TextWidgetLexend(
//                   text: 'Welcome to the Weight Management Programme',
//                   fontSize: 18.sp,
//                   weight: FontWeight.w600,
//                   color: primaryColor,
//                   align: TextAlign.center,
//                 ),
//               ),
//             ),
//
//             SizedBox(height: 16.h),
//
//             /// ---------------- DESCRIPTION ----------------
//             TextWidgetLexend(
//               text: introData.description,
//               align: TextAlign.center,
//               fontSize: 16.sp,
//               weight: FontWeight.w400,
//               height: 1.6,
//               color: black,
//             ),
//
//             SizedBox(height: 20.h),
//
//             /// ---------------- KEY AREAS ----------------
//             _sectionHeader('Key Areas We Will Focus On Include:'),
//
//             SizedBox(height: 20.h),
//
//             ...introData.focusAreas.map((text) => _pillItem(text)),
//
//             SizedBox(height: 20.h),
//
//             /// ---------------- SUITABLE FOR ----------------
//             _sectionHeader('This Programme Is Suitable For:'),
//
//             SizedBox(height: 20.h),
//
//             _pillItemRich([
//               const TextSpan(text: 'Individuals with a BMI of '),
//               const TextSpan(
//                 text: '30 or above',
//                 style: TextStyle(fontWeight: FontWeight.w600),
//               ),
//             ]),
//             _pillItemRich([
//               const TextSpan(text: 'Individuals with a BMI of '),
//               const TextSpan(
//                 text: '27–29.9',
//                 style: TextStyle(fontWeight: FontWeight.w600),
//               ),
//               const TextSpan(text: ' who have additional risk factors'),
//             ]),
//             _pillItemRich([
//               const TextSpan(text: 'Individuals with '),
//               const TextSpan(
//                 text: 'type 2 diabetes',
//                 style: TextStyle(fontWeight: FontWeight.w600),
//               ),
//             ]),
//             _pillItemRich([
//               const TextSpan(text: 'Individuals with '),
//               const TextSpan(
//                 text: 'high blood pressure',
//                 style: TextStyle(fontWeight: FontWeight.w600),
//               ),
//             ]),
//             _pillItemRich([
//               const TextSpan(text: 'Individuals with '),
//               const TextSpan(
//                 text: 'high cholesterol',
//                 style: TextStyle(fontWeight: FontWeight.w600),
//               ),
//             ]),
//             _pillItemRich([
//               const TextSpan(text: 'Individuals with '),
//               const TextSpan(
//                 text: 'prediabetes',
//                 style: TextStyle(fontWeight: FontWeight.w600),
//               ),
//             ]),
//             _pillItemRich([
//               const TextSpan(text: 'Individuals with '),
//               const TextSpan(
//                 text: 'fatty liver disease',
//                 style: TextStyle(fontWeight: FontWeight.w600),
//               ),
//             ]),
//             _pillItemRich([
//               const TextSpan(text: 'Individuals with '),
//               const TextSpan(
//                 text: 'polycystic ovary syndrome (PCOS)',
//                 style: TextStyle(fontWeight: FontWeight.w600),
//               ),
//             ]),
//
//             SizedBox(height: 20.h),
//
//             /// ---------------- PROGRAMME TOPICS ----------------
//             _sectionHeader('This Programme Includes:'),
//
//             SizedBox(height: 20.h),
//
//             ...programmeTopics.map(
//                   (ProgrammeTopic topic) => Container(
//                 margin: EdgeInsets.only(bottom: 20.h),
//                 padding:
//                 EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
//                 decoration: BoxDecoration(
//                   color: white,
//                   borderRadius: BorderRadius.circular(30.r),
//                   boxShadow: [
//                     BoxShadow(
//                       color: const Color(0xFF000000).withOpacity(0.10),
//                       blurRadius: 12,
//                       offset: const Offset(0, 6),
//                     ),
//                   ],
//                 ),
//                 child: ListTile(
//                   contentPadding: EdgeInsets.zero,
//                   title: TextWidgetLexend(
//                     text: topic.title,
//                     fontSize: 14.sp,
//                     weight: FontWeight.w600,
//                     color: black,
//                   ),
//                   trailing: const Icon(Icons.chevron_right),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) =>
//                             ProgrammeTopicDetailsPage(topic: topic),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ),
//             SizedBox(height: 50.h),
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// ---------------- HELPERS ----------------
//
//   Widget _sectionHeader(String title) {
//     return Align(
//       alignment: Alignment.center,
//       child: Container(
//         padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 8.h),
//         decoration: BoxDecoration(
//           color: persianGreen,
//           borderRadius: BorderRadius.circular(30.r),
//         ),
//         child: TextWidgetLexend(
//           text: title,
//           fontSize: 14.sp,
//           weight: FontWeight.w600,
//           color: white,
//         ),
//       ),
//     );
//   }
//
//   Widget _pillItem(String text) {
//     return Container(
//       margin: EdgeInsets.only(bottom: 20.h),
//       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(30.r),
//         border: Border.all(color: primaryColor),
//         color: white,
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 14.w,
//             height: 14.w,
//             decoration: const BoxDecoration(
//               shape: BoxShape.circle,
//               color: green,
//             ),
//           ),
//           SizedBox(width: 16.w),
//           Expanded(
//             child: TextWidgetLexend(
//               text: text,
//               fontSize: 14.sp,
//               weight: FontWeight.w300,
//               color: black,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _pillItemRich(List<TextSpan> spans) {
//     return Container(
//       margin: EdgeInsets.only(bottom: 20.h),
//       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(30.r),
//         border: Border.all(color: primaryColor),
//         color: white,
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: 14.w,
//             height: 14.w,
//             margin: EdgeInsets.only(top: 4.h),
//             decoration: const BoxDecoration(
//               shape: BoxShape.circle,
//               color: green,
//             ),
//           ),
//           SizedBox(width: 16.w),
//           Expanded(
//             child: RichText(
//               text: TextSpan(
//                 style: GoogleFonts.lexend(
//                   textStyle: TextStyle(
//                     fontSize: 14.sp,
//                     fontWeight: FontWeight.w300,
//                     color: black,
//                     height: 1.5,
//                   ),
//                 ),
//                 children: spans,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// /// ---------------- TEXT WIDGET ----------------
//
// class TextWidgetLexend extends StatelessWidget {
//   final String? text;
//   final Color? color;
//   final double? fontSize;
//   final FontWeight? weight;
//   final TextAlign? align;
//   final int? maxLines;
//   final TextOverflow? overflow;
//   final double? height;
//   final bool? underline;
//
//   const TextWidgetLexend({
//     super.key,
//     this.text,
//     this.color,
//     this.fontSize,
//     this.weight,
//     this.align,
//     this.maxLines,
//     this.overflow,
//     this.underline,
//     this.height,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       text ?? '',
//       textAlign: align,
//       maxLines: maxLines,
//       overflow: overflow,
//       style: GoogleFonts.lexend(
//         textStyle: TextStyle(
//           color: color,
//           fontSize: fontSize,
//           fontWeight: weight,
//           height: height,
//           decoration: underline == true
//               ? TextDecoration.underline
//               : TextDecoration.none,
//         ),
//       ),
//     );
//   }
// }
//
// /// ---------------- COLORS ----------------
//
// const Color primaryColor = Color(0xFF5C0091);
// const Color persianGreen = Color(0xFF00A99D);
// const Color backgroundColor = Color(0xFFF8F9FD);
// const Color white = Colors.white;
// const Color black = Colors.black;
// const Color grey = Color(0xFF667085);
// const Color grey4A = Color(0xFF4A5565);
// const Color grey10 = Color(0xFF101828);
// const Color greyFA = Color(0xFFFAFAFA);
// const Color greyF3 = Color(0xFFF3F4F6);
// const Color lightGrey = Color(0xFFD0D5DD);
// const Color whiteSmoke = Color(0xFFF5F5F5);
// const Color orange = Color(0xFFFF6900);
//
