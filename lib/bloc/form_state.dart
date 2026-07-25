import 'package:freezed_annotation/freezed_annotation.dart';

part 'form_state.freezed.dart';

@freezed
class FormBlocState with _$FormBlocState {
  const factory FormBlocState.initial() = _Initial;
  const factory FormBlocState.loading() = _Loading;
  const factory FormBlocState.success() = _Success;
  const factory FormBlocState.error(String error) = _Error;
}
