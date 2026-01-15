import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';


PreferredSizeWidget commonAppBar(
    BuildContext context, {
      required String title,
      bool? yes,
    }) {
  return AppBar(
    backgroundColor: primaryColor,
    elevation: 0,
    centerTitle: true,
    toolbarHeight: 125.h,
    automaticallyImplyLeading: false,

    leading:yes==true? IconButton(

      onPressed: () => Navigator.pop(context),
      icon: SvgPicture.asset(
        'assets/back.svg',
        width: 24,
        height: 24,
        colorFilter: const ColorFilter.mode(
          Colors.white,
          BlendMode.srcIn,
        ),
      ),
    ):SizedBox(),
    

    title: Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: TextWidgetLexend(
        text: title,
        fontSize: 24.sp,
        weight: FontWeight.w600,
        color: white,
        align: TextAlign.center,
        maxLines: 4,

      ),
    ),
    actions: [
      Padding(
        padding:  EdgeInsets.only(right: 24.0),
        child: SvgPicture.asset(
          'assets/back.svg',
          width: 24,
          height: 24,
          colorFilter: const ColorFilter.mode(
            primaryColor,
            BlendMode.srcIn,
          ),
        ),
      ),
    ],

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        bottom: Radius.circular(24.r),
      ),
    ),
  );
}
class TextWidgetLexend extends StatelessWidget {
  final String? text;
  final Color? color;
  final double? fontSize;
  final FontWeight? weight;
  final TextAlign? align;
  final int? maxLines;
  final TextOverflow? overflow;
  final double? height;
  final bool? underline;

  const TextWidgetLexend({
    super.key,
    this.text,
    this.color,
    this.fontSize,
    this.weight,
    this.align,
    this.maxLines,
    this.overflow,
    this.underline,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? '',
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
      style: GoogleFonts.lexend(
        textStyle: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: weight,
          height: height,
          decoration: underline == true
              ? TextDecoration.underline
              : TextDecoration.none,
        ),
      ),
    );
  }
}

/// ---------------- COLORS ----------------

const Color primaryColor = Color(0xFF5C0091);
const Color primaryColorLight = Color(0xFFFEEAFE);
const Color black = Color(0xFF000000);
const Color white = Color(0xFFFFFFFF);
const Color persianGreen = Color(0xFF00A99D);
const Color green = Color(0xFF93C47D);
const Color backgroundColor = Color(0xFFF8F9FD);
