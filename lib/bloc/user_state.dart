import 'package:bloc_example/model/user_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_state.freezed.dart';

@freezed
abstract class UserState with _$UserState {
  const factory UserState.initial() = _Initial;
  const factory UserState.loading() = _Loading;
  const factory UserState.authenticated(UserModel user) = _Authenticated;
  const factory UserState.unauthenticated() = _Unauthenticated;
  const factory UserState.error(String message) = _Error;
  
}