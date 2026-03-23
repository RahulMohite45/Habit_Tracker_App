import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';

class TimeLineView extends StatelessWidget {
  const TimeLineView({
    super.key,
    required this.selectedDate,
    required this.onselectedDateChanged,
  });

  final DateTime selectedDate;
  final void Function(DateTime) onselectedDateChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 95, // 🔥 REQUIRED HEIGHT (IMPORTANT)
      child: EasyDateTimeLine(
        initialDate: selectedDate,
        onDateChange: onselectedDateChanged,
        headerProps: const EasyHeaderProps(
          showHeader: false, // calendar only
        ),
        dayProps: EasyDayProps(
          dayStructure: DayStructure.dayNumDayStr,
          activeDayStyle: DayStyle(
            decoration: BoxDecoration(
              color: Color(0xFF3F51F3),
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
          ),
          inactiveDayStyle: DayStyle(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
          ),
        ),
      ),
    );
  }
}
