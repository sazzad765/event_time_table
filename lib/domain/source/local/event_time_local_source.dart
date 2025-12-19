import 'package:event_time_table/domain/model/event.dart';
import 'package:event_time_table/domain/model/time_slot.dart';
import 'package:event_time_table/domain/model/zone.dart';

abstract class EventTimeLocalSource {
  List<Zone> getZones();

  List<Event> getEvents();

  List<DateTime> generateWeeks();

  List<TimeSlot> generateTimeSlots({int startHour = 0, int endHour = 24});
}
