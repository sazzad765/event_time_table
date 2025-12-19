import 'package:event_time_table/domain/model/time_slot.dart';
import 'package:event_time_table/domain/model/zone.dart';
import 'package:event_time_table/domain/repository/event_time_table_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class GetTimeSlotsUseCase {
  final EventTimeTableRepository _repository;

  GetTimeSlotsUseCase({required EventTimeTableRepository repository})
    : _repository = repository;

  List<TimeSlot> call() {
    return _repository.getTimeSlots();
  }
}
