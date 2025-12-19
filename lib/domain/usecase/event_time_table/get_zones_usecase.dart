import 'package:event_time_table/domain/model/zone.dart';
import 'package:event_time_table/domain/repository/event_time_table_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class GetZonesUseCase {
  final EventTimeTableRepository _repository;

  GetZonesUseCase({required EventTimeTableRepository repository})
    : _repository = repository;

  List<Zone> call() {
    return _repository.getZones();
  }
}
