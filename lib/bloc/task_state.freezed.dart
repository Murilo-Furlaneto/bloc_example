// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskState()';
}


}

/// @nodoc
class $TaskStateCopyWith<$Res>  {
$TaskStateCopyWith(TaskState _, $Res Function(TaskState) __);
}


/// Adds pattern-matching-related methods to [TaskState].
extension TaskStatePatterns on TaskState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadingTaskState value)?  loading,TResult Function( SuccessTaskState value)?  success,TResult Function( ErrorTaskState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadingTaskState() when loading != null:
return loading(_that);case SuccessTaskState() when success != null:
return success(_that);case ErrorTaskState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadingTaskState value)  loading,required TResult Function( SuccessTaskState value)  success,required TResult Function( ErrorTaskState value)  error,}){
final _that = this;
switch (_that) {
case LoadingTaskState():
return loading(_that);case SuccessTaskState():
return success(_that);case ErrorTaskState():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadingTaskState value)?  loading,TResult? Function( SuccessTaskState value)?  success,TResult? Function( ErrorTaskState value)?  error,}){
final _that = this;
switch (_that) {
case LoadingTaskState() when loading != null:
return loading(_that);case SuccessTaskState() when success != null:
return success(_that);case ErrorTaskState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<TaskModel> tasks)?  success,TResult Function( String errorMessage)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadingTaskState() when loading != null:
return loading();case SuccessTaskState() when success != null:
return success(_that.tasks);case ErrorTaskState() when error != null:
return error(_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<TaskModel> tasks)  success,required TResult Function( String errorMessage)  error,}) {final _that = this;
switch (_that) {
case LoadingTaskState():
return loading();case SuccessTaskState():
return success(_that.tasks);case ErrorTaskState():
return error(_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<TaskModel> tasks)?  success,TResult? Function( String errorMessage)?  error,}) {final _that = this;
switch (_that) {
case LoadingTaskState() when loading != null:
return loading();case SuccessTaskState() when success != null:
return success(_that.tasks);case ErrorTaskState() when error != null:
return error(_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class LoadingTaskState implements TaskState {
  const LoadingTaskState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingTaskState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskState.loading()';
}


}




/// @nodoc


class SuccessTaskState implements TaskState {
  const SuccessTaskState(final  List<TaskModel> tasks): _tasks = tasks;
  

 final  List<TaskModel> _tasks;
 List<TaskModel> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}


/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessTaskStateCopyWith<SuccessTaskState> get copyWith => _$SuccessTaskStateCopyWithImpl<SuccessTaskState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessTaskState&&const DeepCollectionEquality().equals(other._tasks, _tasks));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_tasks));

@override
String toString() {
  return 'TaskState.success(tasks: $tasks)';
}


}

/// @nodoc
abstract mixin class $SuccessTaskStateCopyWith<$Res> implements $TaskStateCopyWith<$Res> {
  factory $SuccessTaskStateCopyWith(SuccessTaskState value, $Res Function(SuccessTaskState) _then) = _$SuccessTaskStateCopyWithImpl;
@useResult
$Res call({
 List<TaskModel> tasks
});




}
/// @nodoc
class _$SuccessTaskStateCopyWithImpl<$Res>
    implements $SuccessTaskStateCopyWith<$Res> {
  _$SuccessTaskStateCopyWithImpl(this._self, this._then);

  final SuccessTaskState _self;
  final $Res Function(SuccessTaskState) _then;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tasks = null,}) {
  return _then(SuccessTaskState(
null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<TaskModel>,
  ));
}


}

/// @nodoc


class ErrorTaskState implements TaskState {
  const ErrorTaskState(this.errorMessage);
  

 final  String errorMessage;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorTaskStateCopyWith<ErrorTaskState> get copyWith => _$ErrorTaskStateCopyWithImpl<ErrorTaskState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorTaskState&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,errorMessage);

@override
String toString() {
  return 'TaskState.error(errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ErrorTaskStateCopyWith<$Res> implements $TaskStateCopyWith<$Res> {
  factory $ErrorTaskStateCopyWith(ErrorTaskState value, $Res Function(ErrorTaskState) _then) = _$ErrorTaskStateCopyWithImpl;
@useResult
$Res call({
 String errorMessage
});




}
/// @nodoc
class _$ErrorTaskStateCopyWithImpl<$Res>
    implements $ErrorTaskStateCopyWith<$Res> {
  _$ErrorTaskStateCopyWithImpl(this._self, this._then);

  final ErrorTaskState _self;
  final $Res Function(ErrorTaskState) _then;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? errorMessage = null,}) {
  return _then(ErrorTaskState(
null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
