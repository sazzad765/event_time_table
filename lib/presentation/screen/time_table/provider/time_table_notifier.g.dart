// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_table_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TimeTableNotifier)
const timeTableProvider = TimeTableNotifierProvider._();

final class TimeTableNotifierProvider
    extends $NotifierProvider<TimeTableNotifier, TimeTableState> {
  const TimeTableNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'timeTableProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timeTableNotifierHash();

  @$internal
  @override
  TimeTableNotifier create() => TimeTableNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TimeTableState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TimeTableState>(value),
    );
  }
}

String _$timeTableNotifierHash() => r'ffd44a079dc20a028ada4f45f22f72992bb42290';

abstract class _$TimeTableNotifier extends $Notifier<TimeTableState> {
  TimeTableState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<TimeTableState, TimeTableState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TimeTableState, TimeTableState>,
              TimeTableState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
