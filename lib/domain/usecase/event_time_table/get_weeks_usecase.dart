import 'package:event_time_table/domain/model/zone.dart';
import 'package:event_time_table/domain/repository/event_time_table_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class GetWeeksUseCase {
  final EventTimeTableRepository _repository;

  GetWeeksUseCase({required EventTimeTableRepository repository})
    : _repository = repository;

  List<DateTime> call() {
    return _repository.getWeeks();
  }
}
