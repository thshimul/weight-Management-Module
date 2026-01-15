import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../models/programme_topic.dart';
import '../widgets/appbar.dart';
import 'habit_trackers_page.dart';
import 'pdf_viewer_page.dart';

class ProgrammeTopicDetailsPage extends StatelessWidget {
  final ProgrammeTopic topic;

  const ProgrammeTopicDetailsPage({
    super.key,
    required this.topic,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      /// ✅ SINGLE COMMON APP BAR
      appBar: commonAppBar(
        context,
        title: topic.title,
        yes: true
      ),

      /// ✅ BODY ONLY CONTENT
      body: _buildContent(),
    );
  }

  Widget _buildContent() {
    /// Topic 17 → Habit Tracker
    if (topic.id == '14') {
      return const HabitTrackersPage();
    }

    /// Topic 1–16 → PDF
    final index = int.tryParse(topic.id);
    if (index != null && index >= 1 && index <= 13) {
      return PdfViewerPage(
        assetPath: 'assets/$index.pdf',
      );
    }

    return const Center(child: Text('Content coming soon'));
  }
}
