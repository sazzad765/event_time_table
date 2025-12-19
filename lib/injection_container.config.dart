// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import 'data/repo_impl/event_time_table_repo_impl.dart' as _i605;
import 'data/source_impl/local/event_time_local_source_impl.dart' as _i750;
import 'domain/repository/event_time_table_repository.dart' as _i330;
import 'domain/share_pref/shared_pref.dart' as _i393;
import 'domain/source/local/event_time_local_source.dart' as _i380;
import 'domain/usecase/event_time_table/get_events_usecase.dart' as _i579;
import 'domain/usecase/event_time_table/get_time_slots_usecase.dart' as _i375;
import 'domain/usecase/event_time_table/get_weeks_usecase.dart' as _i893;
import 'domain/usecase/event_time_table/get_zones_usecase.dart' as _i770;
import 'domain/usecase/event_time_table/set_bookmark_usecase.dart' as _i284;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i380.EventTimeLocalSource>(
      () => _i750.EventTimeLocalSourceImpl(),
    );
    gh.lazySingleton<_i330.EventTimeTableRepository>(
      () => _i605.EventTimeTableRepoImpl(
        localSource: gh<_i380.EventTimeLocalSource>(),
        sharePref: gh<_i393.SharePref>(),
      ),
    );
    gh.lazySingleton<_i579.GetEventsUseCase>(
      () => _i579.GetEventsUseCase(
        repository: gh<_i330.EventTimeTableRepository>(),
      ),
    );
    gh.lazySingleton<_i375.GetTimeSlotsUseCase>(
      () => _i375.GetTimeSlotsUseCase(
        repository: gh<_i330.EventTimeTableRepository>(),
      ),
    );
    gh.lazySingleton<_i893.GetWeeksUseCase>(
      () => _i893.GetWeeksUseCase(
        repository: gh<_i330.EventTimeTableRepository>(),
      ),
    );
    gh.lazySingleton<_i770.GetZonesUseCase>(
      () => _i770.GetZonesUseCase(
        repository: gh<_i330.EventTimeTableRepository>(),
      ),
    );
    gh.lazySingleton<_i284.SetBookmarkUseCase>(
      () => _i284.SetBookmarkUseCase(
        repository: gh<_i330.EventTimeTableRepository>(),
      ),
    );
    return this;
  }
}
