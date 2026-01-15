import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'info_pill.dart';

class InfoPillSection extends StatelessWidget {
  final String title;
  final List<String> items;

  const InfoPillSection({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// SECTION TITLE
        Text(
          title,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
          ),
        ),

        SizedBox(height: 12.h),

        /// PILLS
        ...items.map((e) => InfoPill(text: e)),
      ],
    );
  }
}
