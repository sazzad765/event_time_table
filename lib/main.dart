import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:event_time_table/injection_container.dart';
import 'package:event_time_table/l10n/app_localizations.dart';
import 'package:event_time_table/presentation/service/locale_notifier.dart';
import 'package:event_time_table/presentation/utils/app_route/app_route.dart';
import 'package:event_time_table/presentation/utils/theme/theme_data.dart';
import 'package:event_time_table/presentation/widget/custom_toast.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final appRouter = AppRouter();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await injectableConfig();
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      CustomToast.init();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final locale = ref.watch(localeProvider);

        return MaterialApp.router(
          builder: FToastBuilder(),
          debugShowCheckedModeBanner: false,
          title: 'Event Time table',
          theme: lightTheme,
          routerConfig: appRouter.config(),
          locale: locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en'), Locale('ar')],
        );
      },
    );
  }
}
