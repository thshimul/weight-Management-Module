import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/services/habit_tracker_storage.dart';
import '../models/habit_tracker_model.dart';

class HabitTrackerTable extends StatefulWidget {
  final String trackerId;
  final String title;
  final List<HabitTrackerModel> habits;

  const HabitTrackerTable({
    super.key,
    required this.trackerId,
    required this.title,
    required this.habits,
  });

  @override
  State<HabitTrackerTable> createState() => _HabitTrackerTableState();
}

class _HabitTrackerTableState extends State<HabitTrackerTable> {
  final List<String> days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  Map<String, bool> state = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await HabitTrackerStorage.load(widget.trackerId);
    setState(() => state = data);
  }

  void _toggle(String habitId, String day) {
    final key = '${habitId}_$day';
    setState(() {
      state[key] = !(state[key] ?? false);
    });
    HabitTrackerStorage.save(widget.trackerId, state);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 12.h),

        /// HEADER
        Row(
          children: [
            Expanded(child: Text('Habit / Day')),
            ...days.map(
                  (d) => SizedBox(
                width: 28.w,
                child: Text(
                  d,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12.sp),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),

        /// ROWS
        ...widget.habits.map((habit) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 6.h),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    habit.title,
                    style: TextStyle(fontSize: 13.sp),
                  ),
                ),
                ...days.map((day) {
                  final key = '${habit.id}_$day';
                  final checked = state[key] ?? false;

                  return SizedBox(
                    width: 28.w,
                    child: GestureDetector(
                      onTap: () => _toggle(habit.id, day),
                      child: Icon(
                        checked
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                        size: 18.sp,
                        color:
                        checked ? Colors.teal : Colors.grey.shade400,
                      ),
                    ),
                  );
                }),
              ],
            ),
          );
        }),
      ],
    );
  }
}
