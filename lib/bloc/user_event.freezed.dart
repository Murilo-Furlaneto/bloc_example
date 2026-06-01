// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserEvent()';
}


}

/// @nodoc
class $UserEventCopyWith<$Res>  {
$UserEventCopyWith(UserEvent _, $Res Function(UserEvent) __);
}


/// Adds pattern-matching-related methods to [UserEvent].
extension UserEventPatterns on UserEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( UserEventInitial value)?  initial,TResult Function( UserEventLogin value)?  login,TResult Function( UserEventLogout value)?  logout,TResult Function( UserEventRefreshToken value)?  refreshToken,TResult Function( UserEventFetchCurrentUser value)?  fetchCurrentUser,required TResult orElse(),}){
final _that = this;
switch (_that) {
case UserEventInitial() when initial != null:
return initial(_that);case UserEventLogin() when login != null:
return login(_that);case UserEventLogout() when logout != null:
return logout(_that);case UserEventRefreshToken() when refreshToken != null:
return refreshToken(_that);case UserEventFetchCurrentUser() when fetchCurrentUser != null:
return fetchCurrentUser(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( UserEventInitial value)  initial,required TResult Function( UserEventLogin value)  login,required TResult Function( UserEventLogout value)  logout,required TResult Function( UserEventRefreshToken value)  refreshToken,required TResult Function( UserEventFetchCurrentUser value)  fetchCurrentUser,}){
final _that = this;
switch (_that) {
case UserEventInitial():
return initial(_that);case UserEventLogin():
return login(_that);case UserEventLogout():
return logout(_that);case UserEventRefreshToken():
return refreshToken(_that);case UserEventFetchCurrentUser():
return fetchCurrentUser(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( UserEventInitial value)?  initial,TResult? Function( UserEventLogin value)?  login,TResult? Function( UserEventLogout value)?  logout,TResult? Function( UserEventRefreshToken value)?  refreshToken,TResult? Function( UserEventFetchCurrentUser value)?  fetchCurrentUser,}){
final _that = this;
switch (_that) {
case UserEventInitial() when initial != null:
return initial(_that);case UserEventLogin() when login != null:
return login(_that);case UserEventLogout() when logout != null:
return logout(_that);case UserEventRefreshToken() when refreshToken != null:
return refreshToken(_that);case UserEventFetchCurrentUser() when fetchCurrentUser != null:
return fetchCurrentUser(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( String username,  String password)?  login,TResult Function()?  logout,TResult Function()?  refreshToken,TResult Function()?  fetchCurrentUser,required TResult orElse(),}) {final _that = this;
switch (_that) {
case UserEventInitial() when initial != null:
return initial();case UserEventLogin() when login != null:
return login(_that.username,_that.password);case UserEventLogout() when logout != null:
return logout();case UserEventRefreshToken() when refreshToken != null:
return refreshToken();case UserEventFetchCurrentUser() when fetchCurrentUser != null:
return fetchCurrentUser();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( String username,  String password)  login,required TResult Function()  logout,required TResult Function()  refreshToken,required TResult Function()  fetchCurrentUser,}) {final _that = this;
switch (_that) {
case UserEventInitial():
return initial();case UserEventLogin():
return login(_that.username,_that.password);case UserEventLogout():
return logout();case UserEventRefreshToken():
return refreshToken();case UserEventFetchCurrentUser():
return fetchCurrentUser();case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( String username,  String password)?  login,TResult? Function()?  logout,TResult? Function()?  refreshToken,TResult? Function()?  fetchCurrentUser,}) {final _that = this;
switch (_that) {
case UserEventInitial() when initial != null:
return initial();case UserEventLogin() when login != null:
return login(_that.username,_that.password);case UserEventLogout() when logout != null:
return logout();case UserEventRefreshToken() when refreshToken != null:
return refreshToken();case UserEventFetchCurrentUser() when fetchCurrentUser != null:
return fetchCurrentUser();case _:
  return null;

}
}

}

/// @nodoc


class UserEventInitial implements UserEvent {
  const UserEventInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEventInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserEvent.initial()';
}


}




/// @nodoc


class UserEventLogin implements UserEvent {
  const UserEventLogin({required this.username, required this.password});
  

 final  String username;
 final  String password;

/// Create a copy of UserEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserEventLoginCopyWith<UserEventLogin> get copyWith => _$UserEventLoginCopyWithImpl<UserEventLogin>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEventLogin&&(identical(other.username, username) || other.username == username)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,username,password);

@override
String toString() {
  return 'UserEvent.login(username: $username, password: $password)';
}


}

/// @nodoc
abstract mixin class $UserEventLoginCopyWith<$Res> implements $UserEventCopyWith<$Res> {
  factory $UserEventLoginCopyWith(UserEventLogin value, $Res Function(UserEventLogin) _then) = _$UserEventLoginCopyWithImpl;
@useResult
$Res call({
 String username, String password
});




}
/// @nodoc
class _$UserEventLoginCopyWithImpl<$Res>
    implements $UserEventLoginCopyWith<$Res> {
  _$UserEventLoginCopyWithImpl(this._self, this._then);

  final UserEventLogin _self;
  final $Res Function(UserEventLogin) _then;

/// Create a copy of UserEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? username = null,Object? password = null,}) {
  return _then(UserEventLogin(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UserEventLogout implements UserEvent {
  const UserEventLogout();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEventLogout);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserEvent.logout()';
}


}




/// @nodoc


class UserEventRefreshToken implements UserEvent {
  const UserEventRefreshToken();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEventRefreshToken);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserEvent.refreshToken()';
}


}




/// @nodoc


class UserEventFetchCurrentUser implements UserEvent {
  const UserEventFetchCurrentUser();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEventFetchCurrentUser);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserEvent.fetchCurrentUser()';
}


}




// dart format on
