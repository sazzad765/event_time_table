import 'package:event_time_table/domain/model/event.dart';
import 'package:event_time_table/domain/model/time_slot.dart';
import 'package:event_time_table/domain/model/zone.dart';

abstract class EventTimeTableRepository {
  List<Zone> getZones();

  List<Event> getEvents(DateTime date);

  List<DateTime> getWeeks();

  List<TimeSlot> getTimeSlots();

  void setBookmarked({required int id});
}
