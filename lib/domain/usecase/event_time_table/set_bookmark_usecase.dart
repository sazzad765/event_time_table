import 'package:event_time_table/domain/model/zone.dart';
import 'package:event_time_table/domain/repository/event_time_table_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class SetBookmarkUseCase {
  final EventTimeTableRepository _repository;

  SetBookmarkUseCase({required EventTimeTableRepository repository})
    : _repository = repository;

  void call(int id) {
    return _repository.setBookmarked(id: id);
  }
}
