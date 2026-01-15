import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BulletList extends StatelessWidget {
  final List<String> items;

  const BulletList({
    super.key,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items
          .map(
            (item) => Padding(
          padding: EdgeInsets.only(bottom: 6.h),
          child: Text(
            '• $item',
            style: TextStyle(
              fontSize: 14.sp,
              height: 1.5,
            ),
          ),
        ),
      )
          .toList(),
    );
  }
}
