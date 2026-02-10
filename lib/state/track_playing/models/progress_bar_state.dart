import 'package:freezed_annotation/freezed_annotation.dart';

part 'progress_bar_state.freezed.dart';

@freezed
abstract class ProgressBarState with _$ProgressBarState {
  const factory ProgressBarState({
    required Duration current,
    required Duration buffered,
    required Duration total,
  }) = _ProgressBarState;

  factory ProgressBarState.initial() => const ProgressBarState(
    current: Duration.zero,
    buffered: Duration.zero,
    total: Duration.zero,
  );
}
