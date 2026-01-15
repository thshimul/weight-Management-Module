import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'history_page.dart';

class HabitTrackersPage extends StatefulWidget {
  const HabitTrackersPage({super.key});

  @override
  State<HabitTrackersPage> createState() => _HabitTrackersPageState();
}

class _HabitTrackersPageState extends State<HabitTrackersPage>
    with TickerProviderStateMixin {
  String? expandedTrackerId;

  /// ✅ CURRENT WEEK (single source of truth)
  final int currentWeek = weekOfYear(DateTime.now());

  /// ✅ CHECK STATE (week-based)
  final Map<String, bool> state = {};

  /// ✅ SELF QUESTION TEXT (week-based)
  final Map<String, TextEditingController> _selfControllers = {};
  final Map<String, FocusNode> _selfFocusNodes = {};

  final days = const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  final List<String> _selfQuestions = const [
    'How did your meals affect your glucose this week?',
    'Where did you feel the strongest? Where can you improve?',
    'Which habit helped your appetite this week?',
    'What one change will you carry into next week?',
    'What triggered nausea this week?',
    'What helped you feel in control of eating?',
    'What helped you sleep best this week?',
    'Did your eating times support your energy levels?',
    'What went well this week?',
    'What challenged you?',
    'Which habit gave you the best results?',
    'What is ONE habit you will focus on next week?',
    'How did you feel emotionally this week?',
  ];

  /// --------------------------------------------------------------------------
  /// 🔑 WEEK-BASED KEY (TRACKERS)
  /// --------------------------------------------------------------------------
  String makeKey({
    required int week,
    required String trackerId,
    required String habit,
    required String day,
  }) {
    return 'week_${week.toString().padLeft(2, '0')}|$trackerId|$habit|$day';
  }

  /// 🔑 WEEK-BASED KEY (SELF QUESTIONS)
  String selfKey(int week, String question) {
    return 'week_${week.toString().padLeft(2, '0')}|self|$question';
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    for (final c in _selfControllers.values) {
      c.dispose();
    }
    for (final f in _selfFocusNodes.values) {
      f.dispose();
    }
    super.dispose();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();

    final rawState = prefs.getString('habit_tracker_state');
    if (rawState != null) {
      state.addAll(Map<String, bool>.from(jsonDecode(rawState)));
    }

    final rawSelf = prefs.getString('habit_tracker_self_text');
    if (rawSelf != null) {
      final decoded = Map<String, String>.from(jsonDecode(rawSelf));
      decoded.forEach((k, v) {
        _selfControllers[k] = TextEditingController(text: v);
        _selfFocusNodes[k] = FocusNode();
      });
    }

    setState(() {});
  }

  Future<void> _saveState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('habit_tracker_state', jsonEncode(state));
  }

  Future<void> _saveSelfText() async {
    final prefs = await SharedPreferences.getInstance();
    final map = <String, String>{};
    _selfControllers.forEach((k, c) => map[k] = c.text);
    await prefs.setString('habit_tracker_self_text', jsonEncode(map));
  }

  void _toggle(String key) {
    setState(() => state[key] = !(state[key] ?? false));
    _saveState();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16.w),
      children: [
        /// ---------------- HEADER ----------------
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            weekHeader(currentWeek),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HabitHistoryPage(),
                  ),
                );
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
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
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/history.svg',
                      width: 18.w,
                      height: 18.w,
                    ),
                    SizedBox(width: 6.w),
                    TextWidgetLexend(
                      text: 'History',
                      fontSize: 14.sp,
                      weight: FontWeight.w500,
                      color: primaryColor,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 20.h),

        /// ---------------- TRACKERS ----------------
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

        SizedBox(height: 16.h),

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

        SizedBox(height: 16.h),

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

        SizedBox(height: 16.h),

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

        _selfQuestioningCard(),

        SizedBox(height: 50.h),
      ],
    );
  }

  /// ---------------- TRACKER CARD ----------------
  Widget _trackerCard({
    required String id,
    required String title,
    required List<String> habits,
  }) {
    final expanded = expandedTrackerId == id;

    return Container(
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: greyF3),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () =>
                setState(() => expandedTrackerId = expanded ? null : id),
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
                  Icon(
                    expanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
          ),
          if (expanded) ...[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _daysHeader(),
            ),
            SizedBox(height: 12.h),
            ...habits.map((h) => _habitBlock(id, h)),
            SizedBox(height: 16.h),
          ],
        ],
      ),
    );
  }

  /// ---------------- HABIT BLOCK ----------------
  Widget _habitBlock(String trackerId, String habit) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h, left: 16.w, right: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: greyFA,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: TextWidgetLexend(
              text: habit,
              fontSize: 12.sp,
              weight: FontWeight.w400,
              color: grey10,
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            children: List.generate(days.length, (index) {
              final key = makeKey(
                week: currentWeek,
                trackerId: trackerId,
                habit: habit,
                day: days[index],
              );
              final checked = state[key] ?? false;

              return Expanded(
                child: Center(
                  child: GestureDetector(
                    onTap: () => _toggle(key),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        checked
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                        key: ValueKey(checked),
                        color: checked ? persianGreen : lightGrey,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  /// ---------------- DAYS HEADER ----------------
  Widget _daysHeader() {
    return Row(
      children: List.generate(days.length, (i) {
        final isToday = DateTime.now().weekday == i + 1;
        return Expanded(
          child: Center(
            child: TextWidgetLexend(
              text: days[i],
              fontSize: 12.sp,
              weight: FontWeight.w400,
              color: isToday ? orange : grey4A,
            ),
          ),
        );
      }),
    );
  }

  /// ---------------- SELF QUESTIONING ----------------
  Widget _selfQuestioningCard() {
    final expanded = expandedTrackerId == 'self';

    return Container(
      margin: EdgeInsets.only(top: 16.h),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: greyF3),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () =>
                setState(() => expandedTrackerId = expanded ? null : 'self'),
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                children: [
                  Expanded(
                    child: TextWidgetLexend(
                      text: 'Weekly reflection',
                      fontSize: 18.sp,
                      weight: FontWeight.w600,
                      color: black,
                    ),
                  ),
                  Icon(
                    expanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
          ),
          if (expanded)
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
              child: Column(
                children: _selfQuestions.map((q) {
                  final key = selfKey(currentWeek, q);
                  _selfControllers.putIfAbsent(
                      key, () => TextEditingController());
                  _selfFocusNodes.putIfAbsent(key, () => FocusNode());

                  return Padding(
                    padding: EdgeInsets.only(bottom: 14.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextWidgetLexend(
                          text: q,
                          fontSize: 13.sp,
                          weight: FontWeight.w500,
                          color: primaryColor,
                        ),
                        SizedBox(height: 6.h),
                        Container(
                          padding: EdgeInsets.all(10.w),
                          decoration: BoxDecoration(
                            color: greyFA,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: TextField(
                            controller: _selfControllers[key],
                            focusNode: _selfFocusNodes[key],
                            maxLines: null,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: 'write...',
                            ),
                            onChanged: (_) => _saveSelfText(),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }
}

/// ---------------- HELPERS ----------------
Widget weekHeader(int week) {
  return Row(
    children: [
      TextWidgetLexend(
        text: 'Week - ',
        fontSize: 18,
        weight: FontWeight.w600,
        color: black,
      ),
      TextWidgetLexend(
        text: week.toString().padLeft(2, '0'),
        fontSize: 18,
        weight: FontWeight.w600,
        color: orange,
      ),
    ],
  );
}

int weekOfYear(DateTime date) {
  final firstDayOfYear = DateTime(date.year, 1, 1);
  return ((date.difference(firstDayOfYear).inDays + firstDayOfYear.weekday) / 7)
      .ceil();
}

/// ---------------- TEXT ----------------
class TextWidgetLexend extends StatelessWidget {
  final String? text;
  final double? fontSize;
  final FontWeight? weight;
  final Color? color;

  const TextWidgetLexend({
    super.key,
    this.text,
    this.fontSize,
    this.weight,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? '',
      style: GoogleFonts.lexend(
        fontSize: fontSize,
        fontWeight: weight,
        color: color,
      ),
    );
  }
}

/// ---------------- COLORS ----------------
const Color primaryColor = Color(0xFF5C0091);
const Color primaryColorLight = Color(0xFFFEEAFE);
const Color persianGreen = Color(0xFF00A99D);
const Color white = Colors.white;
const Color black = Colors.black;
const Color grey4A = Color(0xFF4A5565);
const Color grey10 = Color(0xFF101828);
const Color greyFA = Color(0xFFFAFAFA);
const Color greyF3 = Color(0xFFF3F4F6);
const Color lightGrey = Color(0xFFD0D5DD);
const Color orange = Color(0xFFFF6900);


// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../widgets/appbar.dart';
// import 'history_page.dart';
//
// class HabitTrackersPage extends StatefulWidget {
//   const HabitTrackersPage({super.key});
//
//   @override
//   State<HabitTrackersPage> createState() => _HabitTrackersPageState();
// }
//
// class _HabitTrackersPageState extends State<HabitTrackersPage> {
//   String? expandedTrackerId;
//
//   /// ✅ WEEK NUMBER (SINGLE SOURCE OF TRUTH)
//   final int currentWeek = weekOfYear(DateTime.now());
//
//   /// ✅ STATE (STORED BY WEEK)
//   final Map<String, bool> state = {};
//
//   final Map<String, TextEditingController> _selfControllers = {};
//   final Map<String, FocusNode> _selfFocusNodes = {};
//
//   final days = const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
//
//   final List<String> _selfQuestions = [
//     'How did your meals affect your glucose this week?',
//     'Where did you feel the strongest? Where can you improve?',
//     'Which habit helped your appetite this week?',
//     'What one change will you carry into next week?',
//     'What triggered nausea this week?',
//     'What helped you feel in control of eating?',
//     'What helped you sleep best this week?',
//     'Did your eating times support your energy levels?',
//     'What went well this week?',
//     'What challenged you?',
//     'Which habit gave you the best results?',
//     'What is ONE habit you will focus on next week?',
//     'How did you feel emotionally this week?',
//   ];
//
//   /// --------------------------------------------------------------------------
//   /// 🔑 WEEK-BASED KEY
//   /// --------------------------------------------------------------------------
//   String makeKey({
//     required int week,
//     required String trackerId,
//     required String habit,
//     required String day,
//   }) {
//     return 'week_${week.toString().padLeft(2, '0')}|$trackerId|$habit|$day';
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     _load();
//   }
//
//   @override
//   void dispose() {
//     for (final c in _selfControllers.values) {
//       c.dispose();
//     }
//     for (final f in _selfFocusNodes.values) {
//       f.dispose();
//     }
//     super.dispose();
//   }
//
//   Future<void> _load() async {
//     final prefs = await SharedPreferences.getInstance();
//     final raw = prefs.getString('habit_tracker_state');
//     if (raw != null) {
//       state.addAll(Map<String, bool>.from(jsonDecode(raw)));
//       setState(() {});
//     }
//   }
//
//   Future<void> _save() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('habit_tracker_state', jsonEncode(state));
//   }
//
//   void _toggle(String key) {
//     setState(() => state[key] = !(state[key] ?? false));
//     _save();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return ListView(
//       padding: EdgeInsets.all(16.w),
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             weekHeader(currentWeek),
//             GestureDetector(
//               behavior: HitTestBehavior.opaque,
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => const HabitHistoryPage(),
//                   ),
//                 );
//               },
//               child: TweenAnimationBuilder<double>(
//                 tween: Tween(begin: 1.0, end: 1.0),
//                 duration: const Duration(milliseconds: 200),
//                 curve: Curves.easeOut,
//                 builder: (context, scale, child) {
//                   return Transform.scale(scale: scale, child: child);
//                 },
//                 child: Container(
//                   padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 8.h),
//                   decoration: BoxDecoration(
//                     color: primaryColorLight,
//                     borderRadius: BorderRadius.circular(14.r),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.12),
//                         blurRadius: 12,
//                         offset: const Offset(0, 6),
//                       ),
//                     ],
//                   ),
//                   child: Center(
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         SvgPicture.asset(
//                           'assets/history.svg',
//                           width: 18.w,
//                           height: 18.w,
//                         ),
//                         SizedBox(width: 5.w,),
//                         TextWidgetLexend(
//                           text: "History",
//                           fontSize: 14.sp,
//                           weight: FontWeight.w500,
//                           color: primaryColor,
//                           align: TextAlign.center,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//         SizedBox(height: 20.h,),
//         _trackerCard(
//           id: 'diabetes',
//           title: 'Diabetes Low-Carb Tracker',
//           habits: const [
//             'Ate 30–50g carbs at each meal',
//             'Protein at every meal',
//             'Walked 10 minutes after meals',
//             'Avoided snacking between meals',
//             'Monitored glucose (morning or post-meal)',
//             'Avoided sugary drinks / juices',
//             'Ate within my eating window',
//             'No food 2–3 hours before bed',
//             'Water goal met (6–8 glasses)',
//           ],
//         ),
//
//         SizedBox(height: 16.h),
//
//         _trackerCard(
//           id: 'weight_loss',
//           title: 'Weight-loss tracker',
//           habits: const [
//             'Low-carb meals (30–50g carbs)',
//             'Portion control (plate method)',
//             'Protein at every meal',
//             'Met eating window (e.g., 8am–6pm)',
//             'No late-night eating',
//             'Hydration (6–8 glasses)',
//             'Physical activity (20–30 minutes)',
//             'Strength exercise',
//             'Mindful eating (slow eating)',
//             'Emotional eating check',
//           ],
//         ),
//
//         SizedBox(height: 16.h),
//
//         _trackerCard(
//           id: 'glp1',
//           title: 'GLP-1 or GLP-1/GIP tracker',
//           habits: const [
//             'Took GLP-1 / GLP-1-GIP medication correctly',
//             'Ate slowly (20+ minutes per meal)',
//             'Avoided overeating (stop at comfortable fullness)',
//             'Ate 30–50g carbs per meal (gentle on digestion)',
//             'Small frequent meals if nauseous',
//             'No alcohol (reduces nausea/pancreatitis risk)',
//             'Hydrated well',
//             'Monitored for side effects (nausea/reflux)',
//             'Met my eating window',
//           ],
//         ),
//
//         SizedBox(height: 16.h),
//
//         _trackerCard(
//           id: 'circadian',
//           title: 'Circadian rhythm tracker',
//           habits: const [
//             'Slept 7–9 hours',
//             'Consistent sleep/wake time',
//             'Ate within my eating window',
//             'No food 2–3 hours before bed',
//             'Morning light (10–20 minutes)',
//             'Avoided late-night screens',
//             'No meals after 8pm',
//             'Evening wind-down routine',
//           ],
//         ),
//
//         _selfQuestioningCard(),
//         SizedBox(height: 50.h),
//       ],
//     );
//   }
//
//   Widget _trackerCard({
//     required String id,
//     required String title,
//     required List<String> habits,
//   }) {
//     final expanded = expandedTrackerId == id;
//
//     return Container(
//       decoration: BoxDecoration(
//         color: white,
//         borderRadius: BorderRadius.circular(20.r),
//         border: Border.all(color: greyF3),
//       ),
//       child: Column(
//         children: [
//           InkWell(
//             onTap: () {
//               setState(() {
//                 expandedTrackerId = expanded ? null : id;
//               });
//             },
//             child: Padding(
//               padding: EdgeInsets.all(16.w),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: TextWidgetLexend(
//                       text: title,
//                       fontSize: 18.sp,
//                       weight: FontWeight.w600,
//                       color: black,
//                     ),
//                   ),
//                   Icon(
//                     expanded
//                         ? Icons.keyboard_arrow_up
//                         : Icons.keyboard_arrow_down,
//                     size: 26.sp,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           if (expanded) ...[
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16.w),
//               child: _daysHeader(),
//             ),
//             SizedBox(height: 12.h),
//             ...habits.map((habit) => _habitBlock(id, habit)),
//             SizedBox(height: 16.h),
//           ],
//         ],
//       ),
//     );
//   }
//
//   Widget _habitBlock(String trackerId, String habit) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: 16.h, left: 16.w, right: 16.w),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
//             decoration: BoxDecoration(
//               color: greyFA,
//               borderRadius: BorderRadius.circular(8.r),
//             ),
//             child: TextWidgetLexend(
//               text: habit,
//               fontSize: 12.sp,
//               weight: FontWeight.w400,
//               color: grey10,
//             ),
//           ),
//
//           SizedBox(height: 10.h),
//
//           Row(
//             children: List.generate(days.length, (index) {
//               final day = days[index];
//
//               /// ✅ WEEK-SAFE KEY
//               final key = makeKey(
//                 week: currentWeek,
//                 trackerId: trackerId,
//                 habit: habit,
//                 day: day,
//               );
//
//               final checked = state[key] ?? false;
//
//               return Expanded(
//                 child: Center(
//                   child: GestureDetector(
//                     onTap: () => _toggle(key),
//                     child: AnimatedSwitcher(
//                       duration: const Duration(milliseconds: 200),
//                       transitionBuilder: (c, a) =>
//                           ScaleTransition(scale: a, child: c),
//                       child: Icon(
//                         checked
//                             ? Icons.check_circle
//                             : Icons.radio_button_unchecked,
//                         key: ValueKey(checked),
//                         size: 26.sp,
//                         color: checked ? persianGreen : lightGrey,
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             }),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _daysHeader() {
//     return Row(
//       children: List.generate(days.length, (index) {
//         final isToday = DateTime.now().weekday == index + 1;
//         return Expanded(
//           child: Center(
//             child: TextWidgetLexend(
//               text: days[index],
//               fontSize: 12.sp,
//               weight: FontWeight.w400,
//               color: isToday ? orange : grey4A,
//             ),
//           ),
//         );
//       }),
//     );
//   }
//
//   Widget _selfQuestioningCard() {
//     final expanded = expandedTrackerId == 'self';
//
//     return Container(
//       margin: EdgeInsets.only(top: 16.h),
//       decoration: BoxDecoration(
//         color: white,
//         borderRadius: BorderRadius.circular(20.r),
//         border: Border.all(color: greyF3),
//       ),
//       child: Column(
//         children: [
//           InkWell(
//             onTap: () {
//               setState(() {
//                 expandedTrackerId = expanded ? null : 'self';
//               });
//             },
//             child: Padding(
//               padding: EdgeInsets.all(16.w),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: TextWidgetLexend(
//                       text: 'Weekly reflection',
//                       fontSize: 18.sp,
//                       weight: FontWeight.w600,
//                       color: black,
//                     ),
//                   ),
//                   Icon(
//                     expanded
//                         ? Icons.keyboard_arrow_up
//                         : Icons.keyboard_arrow_down,
//                     size: 26.sp,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// /// --------------------------------------------------------------------------
// /// HELPERS
// /// --------------------------------------------------------------------------
//
// Widget weekHeader(int week) {
//   return Row(
//     children: [
//       TextWidgetLexend(
//         text: 'Week - ',
//         fontSize: 18.sp,
//         weight: FontWeight.w600,
//         color: black,
//       ),
//       TextWidgetLexend(
//         text: week.toString().padLeft(2, '0'),
//         fontSize: 18.sp,
//         weight: FontWeight.w600,
//         color: orange,
//       ),
//     ],
//   );
// }
//
// int weekOfYear(DateTime date) {
//   final firstDayOfYear = DateTime(date.year, 1, 1);
//   final daysDifference = date.difference(firstDayOfYear).inDays;
//   return ((daysDifference + firstDayOfYear.weekday) / 7).ceil();
// }
//
// /// --------------------------------------------------------------------------
// /// TEXT + COLORS (UNCHANGED)
// /// --------------------------------------------------------------------------
//
// class TextWidgetLexend extends StatelessWidget {
//   final String? text;
//   final Color? color;
//   final double? fontSize;
//   final FontWeight? weight;
//   final TextAlign? align;
//   final double? height;
//
//   const TextWidgetLexend({
//     super.key,
//     this.text,
//     this.color,
//     this.fontSize,
//     this.weight,
//     this.align,
//     this.height,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       text ?? '',
//       textAlign: align,
//       style: GoogleFonts.lexend(
//         textStyle: TextStyle(
//           color: color,
//           fontSize: fontSize,
//           fontWeight: weight,
//           height: height,
//         ),
//       ),
//     );
//   }
// }
//
// const Color primaryColor = Color(0xFF5C0091);
// const Color persianGreen = Color(0xFF00A99D);
// const Color white = Colors.white;
// const Color black = Colors.black;
// const Color grey = Color(0xFF667085);
// const Color grey4A = Color(0xFF4A5565);
// const Color grey10 = Color(0xFF101828);
// const Color greyFA = Color(0xFFFAFAFA);
// const Color greyF3 = Color(0xFFF3F4F6);
// const Color lightGrey = Color(0xFFD0D5DD);
// const Color orange = Color(0xFFFF6900);
//
//
//
