import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:weight_management/app/features/weight_management/pages/history_page.dart' hide TextWidgetLexend, primaryColor;
import '../widgets/appbar.dart';
import 'habit_trackers_page.dart' hide TextWidgetLexend, primaryColor;

class HabitTrackerRootPage extends StatelessWidget {
  const HabitTrackerRootPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      /// ✅ COMMON APP BAR
      appBar: commonAppBar(
        context,
        title: 'Habits Trackers',
        yes: true
      ),


      /// ✅ CONTENT ONLY
      body: const HabitTrackersPage(),
    );
  }
}
