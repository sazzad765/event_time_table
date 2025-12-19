import 'package:event_time_table/domain/usecase/event_time_table/get_events_usecase.dart';
import 'package:event_time_table/domain/usecase/event_time_table/get_time_slots_usecase.dart';
import 'package:event_time_table/domain/usecase/event_time_table/get_weeks_usecase.dart';
import 'package:event_time_table/domain/usecase/event_time_table/get_zones_usecase.dart';
import 'package:event_time_table/domain/usecase/event_time_table/set_bookmark_usecase.dart';
import 'package:event_time_table/injection_container.dart';
import 'package:event_time_table/presentation/screen/time_table/provider/time_table_state.dart';
import 'package:event_time_table/presentation/widget/custom_toast.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'time_table_notifier.g.dart';

@Riverpod(keepAlive: true)
class TimeTableNotifier extends _$TimeTableNotifier {
  @override
  TimeTableState build() {
    return TimeTableState(selectedDay: DateTime.now());
  }

  void generateTimeSlots() {
    final slots = getIt.get<GetTimeSlotsUseCase>();
    state = state.copyWith(timeSlots: slots());
  }

  void generateWeeks() {
    final weeks = getIt.get<GetWeeksUseCase>();
    state = state.copyWith(weeks: weeks());
  }

  void fetchZone() {
    final zones = getIt.get<GetZonesUseCase>();
    state = state.copyWith(zones: zones());
  }

  void fetchEvent() {
    final events = getIt.get<GetEventsUseCase>();
    state = state.copyWith(events: events(state.selectedDay));
  }

  void setSelectedDay(DateTime date) {
    state = state.copyWith(selectedDay: date);
    fetchEvent();
  }

  void setBookmarked({required int id}) {
    getIt.get<SetBookmarkUseCase>()(id);
    fetchEvent();
  }
}
