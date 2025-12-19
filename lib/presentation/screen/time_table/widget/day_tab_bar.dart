import 'package:event_time_table/presentation/screen/time_table/provider/time_table_notifier.dart';
import 'package:event_time_table/presentation/utils/extension/date_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DayTabBar extends StatelessWidget implements PreferredSizeWidget {
  final TabController controller;
  final List<DateTime> weeks;

  const DayTabBar({super.key, required this.controller, required this.weeks});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Consumer(
      builder: (context, ref, child) {
        final selectedDay = ref.watch(timeTableProvider).selectedDay;
        final index = weeks.indexWhere(
          (date) => DateUtils.isSameDay(date, selectedDay),
        );
        if (index != -1 && controller.index != index) {
          controller.animateTo(index);
        }
        return  TabBar(
          dividerHeight: 0,
          padding: EdgeInsets.symmetric(vertical: 8),
          labelPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          indicatorSize: TabBarIndicatorSize.tab,
          indicatorWeight: 3,
          controller: controller,
          isScrollable: true,
          onTap: (value) {
            ref.read(timeTableProvider.notifier).setSelectedDay(weeks[value]);
          },
          labelStyle: theme.textTheme.titleMedium,
          tabs: weeks.map((e) => Text(e.format('EEE dd/MM'))).toList(),
        );
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(48);
}
