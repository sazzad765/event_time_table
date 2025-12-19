import 'package:event_time_table/domain/model/event.dart';
import 'package:event_time_table/domain/model/time_slot.dart';
import 'package:event_time_table/domain/model/zone.dart';
import 'package:event_time_table/domain/repository/event_time_table_repository.dart';
import 'package:event_time_table/domain/share_pref/shared_pref.dart';
import 'package:event_time_table/domain/source/local/event_time_local_source.dart';
import 'package:event_time_table/presentation/utils/extension/date_extension.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: EventTimeTableRepository)
class EventTimeTableRepoImpl extends EventTimeTableRepository {
  final EventTimeLocalSource _localSource;
  final SharePref _sharePref;

  EventTimeTableRepoImpl({
    required EventTimeLocalSource localSource,
    required SharePref sharePref,
  }) : _localSource = localSource,
       _sharePref = sharePref;

  @override
  List<Event> getEvents(DateTime date) {
    final bookmarkedIds = _sharePref.getBookmarked.toSet();

    return _localSource
        .getEvents()
        .where((e) => e.startTime.isSameDate(date))
        .map((e) => e.copyWith(isBookmarked: bookmarkedIds.contains(e.id)))
        .toList();
  }

  @override
  List<Zone> getZones() {
    return _localSource.getZones();
  }

  @override
  List<TimeSlot> getTimeSlots() {
    return _localSource.generateTimeSlots(startHour: 8, endHour: 20);
  }

  @override
  List<DateTime> getWeeks() {
    return _localSource.generateWeeks();
  }

  @override
  void setBookmarked({required int id}) {
    _sharePref.setBookmarked(id: id);
  }
}
