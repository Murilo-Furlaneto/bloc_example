// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskEvent()';
}


}

/// @nodoc
class $TaskEventCopyWith<$Res>  {
$TaskEventCopyWith(TaskEvent _, $Res Function(TaskEvent) __);
}


/// Adds pattern-matching-related methods to [TaskEvent].
extension TaskEventPatterns on TaskEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadTasksEvent value)?  loadTasks,TResult Function( AddNewTaskEvent value)?  addNewTask,TResult Function( UpdateTaskEvent value)?  updateTask,TResult Function( RemoveTaskEvent value)?  removeTask,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadTasksEvent() when loadTasks != null:
return loadTasks(_that);case AddNewTaskEvent() when addNewTask != null:
return addNewTask(_that);case UpdateTaskEvent() when updateTask != null:
return updateTask(_that);case RemoveTaskEvent() when removeTask != null:
return removeTask(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadTasksEvent value)  loadTasks,required TResult Function( AddNewTaskEvent value)  addNewTask,required TResult Function( UpdateTaskEvent value)  updateTask,required TResult Function( RemoveTaskEvent value)  removeTask,}){
final _that = this;
switch (_that) {
case LoadTasksEvent():
return loadTasks(_that);case AddNewTaskEvent():
return addNewTask(_that);case UpdateTaskEvent():
return updateTask(_that);case RemoveTaskEvent():
return removeTask(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadTasksEvent value)?  loadTasks,TResult? Function( AddNewTaskEvent value)?  addNewTask,TResult? Function( UpdateTaskEvent value)?  updateTask,TResult? Function( RemoveTaskEvent value)?  removeTask,}){
final _that = this;
switch (_that) {
case LoadTasksEvent() when loadTasks != null:
return loadTasks(_that);case AddNewTaskEvent() when addNewTask != null:
return addNewTask(_that);case UpdateTaskEvent() when updateTask != null:
return updateTask(_that);case RemoveTaskEvent() when removeTask != null:
return removeTask(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadTasks,TResult Function( String description)?  addNewTask,TResult Function( TaskModel task)?  updateTask,TResult Function( TaskModel task)?  removeTask,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadTasksEvent() when loadTasks != null:
return loadTasks();case AddNewTaskEvent() when addNewTask != null:
return addNewTask(_that.description);case UpdateTaskEvent() when updateTask != null:
return updateTask(_that.task);case RemoveTaskEvent() when removeTask != null:
return removeTask(_that.task);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadTasks,required TResult Function( String description)  addNewTask,required TResult Function( TaskModel task)  updateTask,required TResult Function( TaskModel task)  removeTask,}) {final _that = this;
switch (_that) {
case LoadTasksEvent():
return loadTasks();case AddNewTaskEvent():
return addNewTask(_that.description);case UpdateTaskEvent():
return updateTask(_that.task);case RemoveTaskEvent():
return removeTask(_that.task);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadTasks,TResult? Function( String description)?  addNewTask,TResult? Function( TaskModel task)?  updateTask,TResult? Function( TaskModel task)?  removeTask,}) {final _that = this;
switch (_that) {
case LoadTasksEvent() when loadTasks != null:
return loadTasks();case AddNewTaskEvent() when addNewTask != null:
return addNewTask(_that.description);case UpdateTaskEvent() when updateTask != null:
return updateTask(_that.task);case RemoveTaskEvent() when removeTask != null:
return removeTask(_that.task);case _:
  return null;

}
}

}

/// @nodoc


class LoadTasksEvent implements TaskEvent {
  const LoadTasksEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadTasksEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskEvent.loadTasks()';
}


}




/// @nodoc


class AddNewTaskEvent implements TaskEvent {
  const AddNewTaskEvent(this.description);
  

 final  String description;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddNewTaskEventCopyWith<AddNewTaskEvent> get copyWith => _$AddNewTaskEventCopyWithImpl<AddNewTaskEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddNewTaskEvent&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,description);

@override
String toString() {
  return 'TaskEvent.addNewTask(description: $description)';
}


}

/// @nodoc
abstract mixin class $AddNewTaskEventCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory $AddNewTaskEventCopyWith(AddNewTaskEvent value, $Res Function(AddNewTaskEvent) _then) = _$AddNewTaskEventCopyWithImpl;
@useResult
$Res call({
 String description
});




}
/// @nodoc
class _$AddNewTaskEventCopyWithImpl<$Res>
    implements $AddNewTaskEventCopyWith<$Res> {
  _$AddNewTaskEventCopyWithImpl(this._self, this._then);

  final AddNewTaskEvent _self;
  final $Res Function(AddNewTaskEvent) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? description = null,}) {
  return _then(AddNewTaskEvent(
null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateTaskEvent implements TaskEvent {
  const UpdateTaskEvent(this.task);
  

 final  TaskModel task;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateTaskEventCopyWith<UpdateTaskEvent> get copyWith => _$UpdateTaskEventCopyWithImpl<UpdateTaskEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateTaskEvent&&(identical(other.task, task) || other.task == task));
}


@override
int get hashCode => Object.hash(runtimeType,task);

@override
String toString() {
  return 'TaskEvent.updateTask(task: $task)';
}


}

/// @nodoc
abstract mixin class $UpdateTaskEventCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory $UpdateTaskEventCopyWith(UpdateTaskEvent value, $Res Function(UpdateTaskEvent) _then) = _$UpdateTaskEventCopyWithImpl;
@useResult
$Res call({
 TaskModel task
});


$TaskModelCopyWith<$Res> get task;

}
/// @nodoc
class _$UpdateTaskEventCopyWithImpl<$Res>
    implements $UpdateTaskEventCopyWith<$Res> {
  _$UpdateTaskEventCopyWithImpl(this._self, this._then);

  final UpdateTaskEvent _self;
  final $Res Function(UpdateTaskEvent) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? task = null,}) {
  return _then(UpdateTaskEvent(
null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as TaskModel,
  ));
}

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TaskModelCopyWith<$Res> get task {
  
  return $TaskModelCopyWith<$Res>(_self.task, (value) {
    return _then(_self.copyWith(task: value));
  });
}
}

/// @nodoc


class RemoveTaskEvent implements TaskEvent {
  const RemoveTaskEvent(this.task);
  

 final  TaskModel task;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveTaskEventCopyWith<RemoveTaskEvent> get copyWith => _$RemoveTaskEventCopyWithImpl<RemoveTaskEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveTaskEvent&&(identical(other.task, task) || other.task == task));
}


@override
int get hashCode => Object.hash(runtimeType,task);

@override
String toString() {
  return 'TaskEvent.removeTask(task: $task)';
}


}

/// @nodoc
abstract mixin class $RemoveTaskEventCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory $RemoveTaskEventCopyWith(RemoveTaskEvent value, $Res Function(RemoveTaskEvent) _then) = _$RemoveTaskEventCopyWithImpl;
@useResult
$Res call({
 TaskModel task
});


$TaskModelCopyWith<$Res> get task;

}
/// @nodoc
class _$RemoveTaskEventCopyWithImpl<$Res>
    implements $RemoveTaskEventCopyWith<$Res> {
  _$RemoveTaskEventCopyWithImpl(this._self, this._then);

  final RemoveTaskEvent _self;
  final $Res Function(RemoveTaskEvent) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? task = null,}) {
  return _then(RemoveTaskEvent(
null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as TaskModel,
  ));
}

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TaskModelCopyWith<$Res> get task {
  
  return $TaskModelCopyWith<$Res>(_self.task, (value) {
    return _then(_self.copyWith(task: value));
  });
}
}

// dart format on
