import 'package:bloc_example/model/json_placeholder_todo.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'json_placeholder_state.freezed.dart';

@freezed
abstract class JsonPlaceholderState with _$JsonPlaceholderState {
   const factory JsonPlaceholderState.initial() = _Initial;
   const factory JsonPlaceholderState.loading() = _Loading;
  const  factory JsonPlaceholderState.loaded(List data) = _Loaded;
  const  factory JsonPlaceholderState.error(String message) = _Error;
}