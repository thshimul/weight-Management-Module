import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weight_management/app/features/weight_management/widgets/appbar.dart';

/// ---------------- COLORS ----------------
const Color primaryColor = Color(0xFF5C0091);
const Color persianGreen = Color(0xFF00A99D);
const Color backgroundColor = Color(0xFFF8F9FD);
const Color white = Colors.white;
const Color black = Colors.black;
const Color grey = Color(0xFF667085);
const Color grey4A = Color(0xFF4A5565);
const Color grey10 = Color(0xFF101828);
const Color greyFA = Color(0xFFFAFAFA);
const Color greyF3 = Color(0xFFF3F4F6);
const Color lightGrey = Color(0xFFD0D5DD);
const Color orange = Color(0xFFFF6900);

class HabitHistoryPage extends StatefulWidget {
  const HabitHistoryPage({super.key});

  @override
  State<HabitHistoryPage> createState() => _HabitHistoryPageState();
}

class _HabitHistoryPageState extends State<HabitHistoryPage>
    with TickerProviderStateMixin {
  final Map<String, bool> state = {};
  String? expandedId;

  int selectedWeek = weekOfYear(DateTime.now());

  final List<String> days = const [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun'
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('habit_tracker_state');
    if (raw != null) {
      state.addAll(Map<String, bool>.from(jsonDecode(raw)));
      setState(() {});
    }
  }

  /// ---------------- WEEK KEY ----------------
  String _key(int week, String trackerId, String habit, String day) {
    return 'week_${week.toString().padLeft(2, '0')}|$trackerId|$habit|$day';
  }

  int _completedCount(int week, String trackerId, String habit) {
    int count = 0;
    for (final d in days) {
      if (state[_key(week, trackerId, habit, d)] == true) {
        count++;
      }
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: commonAppBar(context, title: "Habit Tracker History",yes: true),
      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          _weekSelector(),

          _trackerCard(
            id: 'diabetes',
            title: 'Diabetes Low-Carb Tracker',
            habits: const [
              'Ate 30–50g carbs at each meal',
              'Protein at every meal',
              'Walked 10 minutes after meals',
              'Avoided snacking between meals',
              'Monitored glucose (morning or post-meal)',
              'Avoided sugary drinks / juices',
              'Ate within my eating window',
              'No food 2–3 hours before bed',
              'Water goal met (6–8 glasses)',
            ],
          ),

          _trackerCard(
            id: 'weight_loss',
            title: 'Weight-loss tracker',
            habits: const [
              'Low-carb meals (30–50g carbs)',
              'Portion control (plate method)',
              'Protein at every meal',
              'Met eating window (e.g., 8am–6pm)',
              'No late-night eating',
              'Hydration (6–8 glasses)',
              'Physical activity (20–30 minutes)',
              'Strength exercise',
              'Mindful eating (slow eating)',
              'Emotional eating check',
            ],
          ),

          _trackerCard(
            id: 'glp1',
            title: 'GLP-1 or GLP-1/GIP tracker',
            habits: const [
              'Took GLP-1 / GLP-1-GIP medication correctly',
              'Ate slowly (20+ minutes per meal)',
              'Avoided overeating (stop at comfortable fullness)',
              'Ate 30–50g carbs per meal (gentle on digestion)',
              'Small frequent meals if nauseous',
              'No alcohol (reduces nausea/pancreatitis risk)',
              'Hydrated well',
              'Monitored for side effects (nausea/reflux)',
              'Met my eating window',
            ],
          ),

          _trackerCard(
            id: 'circadian',
            title: 'Circadian rhythm tracker',
            habits: const [
              'Slept 7–9 hours',
              'Consistent sleep/wake time',
              'Ate within my eating window',
              'No food 2–3 hours before bed',
              'Morning light (10–20 minutes)',
              'Avoided late-night screens',
              'No meals after 8pm',
              'Evening wind-down routine',
            ],
          ),
        ],
      ),
    );
  }



  /// ---------------- WEEK SELECTOR ----------------
  Widget _weekSelector() {
    return GestureDetector(
      onTap: _showWeekPicker,
      child: Padding(
        padding: EdgeInsets.only(bottom: 16.h),
        child: Row(
          children: [
            TextWidgetLexend(
              text: 'Week - ',
              fontSize: 18.sp,
              weight: FontWeight.w600,
              color: black,
            ),
            TextWidgetLexend(
              text: selectedWeek.toString().padLeft(2, '0'),
              fontSize: 18.sp,
              weight: FontWeight.w600,
              color: orange,
            ),
            const Icon(Icons.keyboard_arrow_down),
          ],
        ),
      ),
    );
  }

  void _showWeekPicker() {
    showModalBottomSheet(
      context: context,
      builder: (_) => ListView.builder(
        itemCount: 52,
        itemBuilder: (_, i) {
          final w = i + 1;
          return ListTile(
            title: Text('Week ${w.toString().padLeft(2, '0')}'),
            onTap: () {
              setState(() => selectedWeek = w);
              Navigator.pop(context);
            },
          );
        },
      ),
    );
  }

  /// ---------------- TRACKER CARD ----------------
  Widget _trackerCard({
    required String id,
    required String title,
    required List<String> habits,
  }) {
    final expanded = expandedId == id;

    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: greyF3),
        ),
        child: Column(
          children: [
            InkWell(
              onTap: () =>
                  setState(() => expandedId = expanded ? null : id),
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Row(
                  children: [
                    Expanded(
                      child: TextWidgetLexend(
                        text: title,
                        fontSize: 18.sp,
                        weight: FontWeight.w600,
                        color: black,
                      ),
                    ),
                    AnimatedRotation(
                      turns: expanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: const Icon(Icons.keyboard_arrow_down),
                    ),
                  ],
                ),
              ),
            ),

            if (expanded)
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                child: Column(
                  children: habits.map((h) {
                    final done = _completedCount(selectedWeek, id, h);
                    return _historyRow(h, done);
                  }).toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// ---------------- HISTORY ROW ----------------
  Widget _historyRow(String text, int done) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: greyFA,
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextWidgetLexend(
              text: text,
              fontSize: 12.sp,
              weight: FontWeight.w400,
              color: grey10,
            ),
          ),
          SizedBox(width: 10.w,),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: orange.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: TextWidgetLexend(
              text: '$done/7 days',
              fontSize: 11.sp,
              weight: FontWeight.w500,
              color: orange,
            ),
          ),
        ],
      ),
    );
  }
}

/// ---------------- HELPERS ----------------
int weekOfYear(DateTime date) {
  final firstDay = DateTime(date.year, 1, 1);
  return ((date.difference(firstDay).inDays + firstDay.weekday) / 7).ceil();
}

/// ---------------- TEXT ----------------
class TextWidgetLexend extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight weight;
  final Color color;

  const TextWidgetLexend({
    super.key,
    required this.text,
    required this.fontSize,
    required this.weight,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.lexend(
        fontSize: fontSize,
        fontWeight: weight,
        color: color,
      ),
    );
  }
}
