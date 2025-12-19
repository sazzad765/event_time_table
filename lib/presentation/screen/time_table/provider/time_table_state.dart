import 'package:collection/collection.dart';
import 'package:event_time_table/domain/model/event.dart';
import 'package:event_time_table/domain/model/time_slot.dart';
import 'package:event_time_table/domain/model/zone.dart';

class TimeTableState {
  final List<DateTime> weeks;
  final List<TimeSlot> timeSlots;
  final List<Event> events;
  final List<Zone> zones;
  final DateTime selectedDay;

  const TimeTableState({
    this.weeks = const [],
    this.timeSlots = const [],
    this.events = const [],
    this.zones = const [],
    required this.selectedDay,
  });

  Event? getEventsByZoneTimeSlot(DateTime timeSlot, int zoneId) {
    return events.firstWhereOrNull((event) {
      final bool isZoneMatch = event.zoneId == zoneId;

      final DateTime eventTimeOnly = DateTime(
        0,
        0,
        0,
        event.startTime.hour,
        event.startTime.minute,
      );

      final DateTime slotEndTimeOnly = timeSlot.add(
        const Duration(minutes: 30),
      );

      final bool isTimeMatch =
          eventTimeOnly.isAtSameMomentAs(timeSlot) ||
          (eventTimeOnly.isAfter(timeSlot) &&
              eventTimeOnly.isBefore(slotEndTimeOnly));

      return isZoneMatch && isTimeMatch;
    });
  }

  TimeTableState copyWith({
    List<DateTime>? weeks,
    List<TimeSlot>? timeSlots,
    List<Event>? events,
    List<Zone>? zones,
    DateTime? selectedDay,
  }) {
    return TimeTableState(
      weeks: weeks ?? this.weeks,
      timeSlots: timeSlots ?? this.timeSlots,
      events: events ?? this.events,
      zones: zones ?? this.zones,
      selectedDay: selectedDay ?? this.selectedDay,
    );
  }
}
