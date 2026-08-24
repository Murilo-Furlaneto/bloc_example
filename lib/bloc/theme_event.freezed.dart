// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'theme_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ThemeEvent {

 ThemeMode get themeMode;
/// Create a copy of ThemeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ThemeEventCopyWith<ThemeEvent> get copyWith => _$ThemeEventCopyWithImpl<ThemeEvent>(this as ThemeEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ThemeEvent&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode));
}


@override
int get hashCode => Object.hash(runtimeType,themeMode);

@override
String toString() {
  return 'ThemeEvent(themeMode: $themeMode)';
}


}

/// @nodoc
abstract mixin class $ThemeEventCopyWith<$Res>  {
  factory $ThemeEventCopyWith(ThemeEvent value, $Res Function(ThemeEvent) _then) = _$ThemeEventCopyWithImpl;
@useResult
$Res call({
 ThemeMode themeMode
});




}
/// @nodoc
class _$ThemeEventCopyWithImpl<$Res>
    implements $ThemeEventCopyWith<$Res> {
  _$ThemeEventCopyWithImpl(this._self, this._then);

  final ThemeEvent _self;
  final $Res Function(ThemeEvent) _then;

/// Create a copy of ThemeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? themeMode = null,}) {
  return _then(_self.copyWith(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemeMode,
  ));
}

}


/// Adds pattern-matching-related methods to [ThemeEvent].
extension ThemeEventPatterns on ThemeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ToggleThemeEvent value)?  toggleTheme,TResult Function( SetLightThemeEvent value)?  setLightTheme,TResult Function( SetDarkThemeEvent value)?  setDarkTheme,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ToggleThemeEvent() when toggleTheme != null:
return toggleTheme(_that);case SetLightThemeEvent() when setLightTheme != null:
return setLightTheme(_that);case SetDarkThemeEvent() when setDarkTheme != null:
return setDarkTheme(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ToggleThemeEvent value)  toggleTheme,required TResult Function( SetLightThemeEvent value)  setLightTheme,required TResult Function( SetDarkThemeEvent value)  setDarkTheme,}){
final _that = this;
switch (_that) {
case ToggleThemeEvent():
return toggleTheme(_that);case SetLightThemeEvent():
return setLightTheme(_that);case SetDarkThemeEvent():
return setDarkTheme(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ToggleThemeEvent value)?  toggleTheme,TResult? Function( SetLightThemeEvent value)?  setLightTheme,TResult? Function( SetDarkThemeEvent value)?  setDarkTheme,}){
final _that = this;
switch (_that) {
case ToggleThemeEvent() when toggleTheme != null:
return toggleTheme(_that);case SetLightThemeEvent() when setLightTheme != null:
return setLightTheme(_that);case SetDarkThemeEvent() when setDarkTheme != null:
return setDarkTheme(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ThemeMode themeMode)?  toggleTheme,TResult Function( ThemeMode themeMode)?  setLightTheme,TResult Function( ThemeMode themeMode)?  setDarkTheme,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ToggleThemeEvent() when toggleTheme != null:
return toggleTheme(_that.themeMode);case SetLightThemeEvent() when setLightTheme != null:
return setLightTheme(_that.themeMode);case SetDarkThemeEvent() when setDarkTheme != null:
return setDarkTheme(_that.themeMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ThemeMode themeMode)  toggleTheme,required TResult Function( ThemeMode themeMode)  setLightTheme,required TResult Function( ThemeMode themeMode)  setDarkTheme,}) {final _that = this;
switch (_that) {
case ToggleThemeEvent():
return toggleTheme(_that.themeMode);case SetLightThemeEvent():
return setLightTheme(_that.themeMode);case SetDarkThemeEvent():
return setDarkTheme(_that.themeMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ThemeMode themeMode)?  toggleTheme,TResult? Function( ThemeMode themeMode)?  setLightTheme,TResult? Function( ThemeMode themeMode)?  setDarkTheme,}) {final _that = this;
switch (_that) {
case ToggleThemeEvent() when toggleTheme != null:
return toggleTheme(_that.themeMode);case SetLightThemeEvent() when setLightTheme != null:
return setLightTheme(_that.themeMode);case SetDarkThemeEvent() when setDarkTheme != null:
return setDarkTheme(_that.themeMode);case _:
  return null;

}
}

}

/// @nodoc


class ToggleThemeEvent implements ThemeEvent {
  const ToggleThemeEvent(this.themeMode);
  

@override final  ThemeMode themeMode;

/// Create a copy of ThemeEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleThemeEventCopyWith<ToggleThemeEvent> get copyWith => _$ToggleThemeEventCopyWithImpl<ToggleThemeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleThemeEvent&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode));
}


@override
int get hashCode => Object.hash(runtimeType,themeMode);

@override
String toString() {
  return 'ThemeEvent.toggleTheme(themeMode: $themeMode)';
}


}

/// @nodoc
abstract mixin class $ToggleThemeEventCopyWith<$Res> implements $ThemeEventCopyWith<$Res> {
  factory $ToggleThemeEventCopyWith(ToggleThemeEvent value, $Res Function(ToggleThemeEvent) _then) = _$ToggleThemeEventCopyWithImpl;
@override @useResult
$Res call({
 ThemeMode themeMode
});




}
/// @nodoc
class _$ToggleThemeEventCopyWithImpl<$Res>
    implements $ToggleThemeEventCopyWith<$Res> {
  _$ToggleThemeEventCopyWithImpl(this._self, this._then);

  final ToggleThemeEvent _self;
  final $Res Function(ToggleThemeEvent) _then;

/// Create a copy of ThemeEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? themeMode = null,}) {
  return _then(ToggleThemeEvent(
null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemeMode,
  ));
}


}

/// @nodoc


class SetLightThemeEvent implements ThemeEvent {
  const SetLightThemeEvent(this.themeMode);
  

@override final  ThemeMode themeMode;

/// Create a copy of ThemeEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetLightThemeEventCopyWith<SetLightThemeEvent> get copyWith => _$SetLightThemeEventCopyWithImpl<SetLightThemeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetLightThemeEvent&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode));
}


@override
int get hashCode => Object.hash(runtimeType,themeMode);

@override
String toString() {
  return 'ThemeEvent.setLightTheme(themeMode: $themeMode)';
}


}

/// @nodoc
abstract mixin class $SetLightThemeEventCopyWith<$Res> implements $ThemeEventCopyWith<$Res> {
  factory $SetLightThemeEventCopyWith(SetLightThemeEvent value, $Res Function(SetLightThemeEvent) _then) = _$SetLightThemeEventCopyWithImpl;
@override @useResult
$Res call({
 ThemeMode themeMode
});




}
/// @nodoc
class _$SetLightThemeEventCopyWithImpl<$Res>
    implements $SetLightThemeEventCopyWith<$Res> {
  _$SetLightThemeEventCopyWithImpl(this._self, this._then);

  final SetLightThemeEvent _self;
  final $Res Function(SetLightThemeEvent) _then;

/// Create a copy of ThemeEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? themeMode = null,}) {
  return _then(SetLightThemeEvent(
null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemeMode,
  ));
}


}

/// @nodoc


class SetDarkThemeEvent implements ThemeEvent {
  const SetDarkThemeEvent(this.themeMode);
  

@override final  ThemeMode themeMode;

/// Create a copy of ThemeEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetDarkThemeEventCopyWith<SetDarkThemeEvent> get copyWith => _$SetDarkThemeEventCopyWithImpl<SetDarkThemeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetDarkThemeEvent&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode));
}


@override
int get hashCode => Object.hash(runtimeType,themeMode);

@override
String toString() {
  return 'ThemeEvent.setDarkTheme(themeMode: $themeMode)';
}


}

/// @nodoc
abstract mixin class $SetDarkThemeEventCopyWith<$Res> implements $ThemeEventCopyWith<$Res> {
  factory $SetDarkThemeEventCopyWith(SetDarkThemeEvent value, $Res Function(SetDarkThemeEvent) _then) = _$SetDarkThemeEventCopyWithImpl;
@override @useResult
$Res call({
 ThemeMode themeMode
});




}
/// @nodoc
class _$SetDarkThemeEventCopyWithImpl<$Res>
    implements $SetDarkThemeEventCopyWith<$Res> {
  _$SetDarkThemeEventCopyWithImpl(this._self, this._then);

  final SetDarkThemeEvent _self;
  final $Res Function(SetDarkThemeEvent) _then;

/// Create a copy of ThemeEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? themeMode = null,}) {
  return _then(SetDarkThemeEvent(
null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemeMode,
  ));
}


}

// dart format on
