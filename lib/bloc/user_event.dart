import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_event.freezed.dart';

@freezed
abstract class UserEvent with _$UserEvent {
  const factory UserEvent.initial() = UserEventInitial;
  const factory UserEvent.login({
    required String username,
    required String password,
  }) = UserEventLogin;
  const factory UserEvent.logout() = UserEventLogout;
  const factory UserEvent.refreshToken() = UserEventRefreshToken;
  const factory UserEvent.fetchCurrentUser() = UserEventFetchCurrentUser;
  
}