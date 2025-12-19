import 'package:event_time_table/domain/model/event.dart';
import 'package:event_time_table/domain/model/time_slot.dart';
import 'package:event_time_table/domain/model/zone.dart';
import 'package:event_time_table/domain/source/local/event_time_local_source.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: EventTimeLocalSource)
class EventTimeLocalSourceImpl extends EventTimeLocalSource {
  @override
  List<DateTime> generateWeeks() {
    final List<DateTime> weeks = [];
    List.generate(7, (index) {
      final date = DateTime.now().add(Duration(days: index));
      weeks.add(date);
    });

    return weeks;
  }

  @override
  List<TimeSlot> generateTimeSlots({int startHour = 0, int endHour = 24}) {
    final List<TimeSlot> slots = [];
    int id = 1;
    DateTime current = DateTime(0, 0, 0, startHour, 0);
    final int totalMinutes = ((endHour - startHour) * 60) + 1;
    for (int m = 0; m < totalMinutes; m += 30) {
      slots.add(TimeSlot(id: id++, name: current));

      current = current.add(const Duration(minutes: 30));
    }
    return slots;
  }

  @override
  List<Zone> getZones() {
    final List<Zone> zones = [
      Zone(id: 1, name: 'Zone A'),
      Zone(id: 2, name: 'Zone B'),
      Zone(id: 3, name: 'Zone C'),
    ];
    return zones;
  }

  @override
  List<Event> getEvents() {
    final dateTime = DateTime.now();
    final nextDay = DateTime.now().add(const Duration(days: 1));
    final List<Event> events = [
      Event(
        id: 1,
        zoneId: 1,
        title: 'Daily Standup',
        startTime: dateTime.copyWith(hour: 8, minute: 30),
        endTime: dateTime.copyWith(hour: 9, minute: 0),
      ),
      Event(
        id: 2,
        zoneId: 1,
        title: 'Sprint Planning',
        startTime: dateTime.copyWith(hour: 9, minute: 0),
        endTime: dateTime.copyWith(hour: 10, minute: 30),
      ),
      Event(
        id: 3,
        zoneId: 1,
        title: 'Design Review',
        startTime: dateTime.copyWith(hour: 11, minute: 0),
        endTime: dateTime.copyWith(hour: 12, minute: 0),
      ),
      Event(
        id: 4,
        zoneId: 1,
        title: 'Client Presentation',
        startTime: dateTime.copyWith(hour: 15, minute: 0),
        endTime: dateTime.copyWith(hour: 16, minute: 0),
      ),

      Event(
        id: 5,
        zoneId: 2,
        title: 'Project Kickoff',
        startTime: dateTime.copyWith(hour: 9, minute: 30),
        endTime: dateTime.copyWith(hour: 10, minute: 30),
      ),
      Event(
        id: 6,
        zoneId: 2,
        title: 'Backend Sync',
        startTime: dateTime.copyWith(hour: 11, minute: 0),
        endTime: dateTime.copyWith(hour: 12, minute: 0),
      ),
      Event(
        id: 7,
        zoneId: 2,
        title: 'Architecture Discussion',
        startTime: dateTime.copyWith(hour: 14, minute: 0),
        endTime: dateTime.copyWith(hour: 15, minute: 30),
      ),

      Event(
        id: 8,
        zoneId: 3,
        title: 'HR Interview',
        startTime: dateTime.copyWith(hour: 10, minute: 0),
        endTime: dateTime.copyWith(hour: 11, minute: 0),
      ),
      Event(
        id: 9,
        zoneId: 3,
        title: 'Product Demo',
        startTime: dateTime.copyWith(hour: 13, minute: 0),
        endTime: dateTime.copyWith(hour: 14, minute: 0),
      ),
      Event(
        id: 10,
        zoneId: 3,
        title: 'Retrospective',
        startTime: dateTime.copyWith(hour: 16, minute: 0),
        endTime: dateTime.copyWith(hour: 17, minute: 0),
      ),

      Event(
        id: 11,
        zoneId: 1,
        title: 'Daily Standup',
        startTime: nextDay.copyWith(hour: 9, minute: 30),
        endTime: nextDay.copyWith(hour: 10, minute: 0),
      ),
      Event(
        id: 12,
        zoneId: 1,
        title: 'Sprint Planning',
        startTime: nextDay.copyWith(hour: 11, minute: 0),
        endTime: nextDay.copyWith(hour: 12, minute: 30),
      ),
    ];

    return events;
  }
}
