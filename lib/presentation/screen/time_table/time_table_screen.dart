import 'package:auto_route/annotations.dart';
import 'package:event_time_table/presentation/screen/time_table/provider/time_table_notifier.dart';
import 'package:event_time_table/presentation/screen/time_table/widget/day_tab_bar.dart';
import 'package:event_time_table/presentation/screen/time_table/widget/event_card.dart';
import 'package:event_time_table/presentation/screen/time_table/widget/time_column.dart';
import 'package:event_time_table/presentation/screen/time_table/widget/zone_header.dart';
import 'package:event_time_table/presentation/utils/constant/app_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

@RoutePage()
class TimeTableScreen extends ConsumerStatefulWidget {
  const TimeTableScreen({super.key});

  @override
  ConsumerState<TimeTableScreen> createState() => _TimeTableScreenState();
}

class _TimeTableScreenState extends ConsumerState<TimeTableScreen>
    with SingleTickerProviderStateMixin {
  late TabController _dayTabController;
  final ScrollController _timeController = ScrollController();
  final Map<int, ScrollController> _zoneControllers = {};

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(timeTableProvider.notifier).generateTimeSlots();
      ref.read(timeTableProvider.notifier).generateWeeks();
      ref.read(timeTableProvider.notifier).fetchZone();
      ref.read(timeTableProvider.notifier).fetchEvent();
    });

    _dayTabController = TabController(length: 7, vsync: this);

    _timeController.addListener(() => _syncScroll(_timeController));
  }

  void _syncScroll(ScrollController source) {
    final offset = source.offset;

    if (_timeController.hasClients && _timeController.offset != offset) {
      _timeController.jumpTo(offset);
    }

    for (final controller in _zoneControllers.values) {
      if (controller.hasClients && controller.offset != offset) {
        controller.jumpTo(offset);
      }
    }
  }

  void _initZoneControllers(List zones) {
    for (final zone in zones) {
      _zoneControllers.putIfAbsent(zone.id, () {
        final controller = ScrollController();
        controller.addListener(() => _syncScroll(controller));
        return controller;
      });
    }

    final currentIds = zones.map((z) => z.id).toSet();
    _zoneControllers.removeWhere((id, controller) {
      if (!currentIds.contains(id)) {
        controller.dispose();
        return true;
      }
      return false;
    });
  }

  @override
  void dispose() {
    _timeController.dispose();
    _zoneControllers.forEach((_, controller) => controller.dispose());
    _dayTabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(timeTableProvider);

    _initZoneControllers(state.zones);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Timetable'),
        bottom: state.weeks.isEmpty
            ? null
            : DayTabBar(controller: _dayTabController, weeks: state.weeks),
      ),
      body: Center(
        child: Row(
          children: [
            if (state.timeSlots.isNotEmpty)
              TimeColumn(
                scrollController: _timeController,
                timeSlots: state.timeSlots,
              ),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: state.zones.map((e) {
                    final controller = _zoneControllers[e.id];
                    return Column(
                      children: [
                        ZoneHeader(zone: e),
                        Expanded(
                          child: SizedBox(
                            width: AppConstant.slotWidth,
                            height:
                                state.timeSlots.length * AppConstant.slotHeight,
                            child: ListView.builder(
                              controller: controller,
                              physics: const AlwaysScrollableScrollPhysics(),
                              itemCount: state.timeSlots.length,
                              itemBuilder: (context, index) {
                                final slot = state.timeSlots[index];
                                final event = state.getEventsByZoneTimeSlot(
                                  slot.name,
                                  e.id,
                                );

                                if (event == null) {
                                  return SizedBox(
                                    height: AppConstant.slotHeight,
                                  );
                                }

                                return EventCard(item: event);
                              },
                            ),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
