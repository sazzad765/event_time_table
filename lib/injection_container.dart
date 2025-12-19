import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:event_time_table/data/di/setup_storage.dart';

import 'injection_container.config.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
Future<void> injectableConfig() async {
  getIt.init();
  await setupStorage();
}
