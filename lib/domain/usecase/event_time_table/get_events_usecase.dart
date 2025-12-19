import 'package:event_time_table/domain/model/event.dart';
import 'package:event_time_table/domain/repository/event_time_table_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class GetEventsUseCase {
  final EventTimeTableRepository _repository;

  GetEventsUseCase({required EventTimeTableRepository repository})
    : _repository = repository;

  List<Event> call(DateTime date) {
    return _repository.getEvents(date);
  }
}
