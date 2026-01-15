import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../models/topic_block.dart';
import '../models/topic_content.dart';
import 'topic_section_card.dart';
import 'highlight_box.dart';
import 'bullet_list.dart';

class TopicContentRenderer extends StatelessWidget {
  final TopicContent content;

  const TopicContentRenderer({
    super.key,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// INTRO
        Text(
          content.intro,
          style: TextStyle(
            fontSize: 14.sp,
            height: 1.6,
            color: Colors.grey.shade800,
          ),
        ),

        SizedBox(height: 24.h),

        /// BLOCKS
        ...content.blocks.map(_buildBlock),
      ],
    );
  }

  Widget _buildBlock(TopicBlock block) {
    switch (block.type) {
      case TopicBlockType.section:
        return TopicSectionCard(
          title: block.title!,
          text: block.text!,
        );

      case TopicBlockType.paragraph:
        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: Text(
            block.text!,
            style: TextStyle(
              fontSize: 14.sp,
              height: 1.6,
            ),
          ),
        );

      case TopicBlockType.bulletList:
        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: BulletList(items: block.items!),
        );

      case TopicBlockType.funFact:
        return HighlightBox(
          title: block.title!,
          backgroundColor: const Color(0xFFE0F2F1),
          child: Text(
            block.text!,
            style: TextStyle(fontSize: 14.sp, height: 1.5),
          ),
        );

      case TopicBlockType.takeBacks:
        return HighlightBox(
          title: block.title!,
          backgroundColor: const Color(0xFFFFEBEE),
          child: BulletList(items: block.items!),
        );

      case TopicBlockType.tips:
        return HighlightBox(
          title: block.title!,
          backgroundColor: const Color(0xFFE3F2FD),
          child: Text(
            block.text!,
            style: TextStyle(fontSize: 14.sp, height: 1.5),
          ),
        );
    }
  }
}
