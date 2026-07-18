// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'json_placeholder_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JsonPlaceholderEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JsonPlaceholderEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'JsonPlaceholderEvent()';
}


}

/// @nodoc
class $JsonPlaceholderEventCopyWith<$Res>  {
$JsonPlaceholderEventCopyWith(JsonPlaceholderEvent _, $Res Function(JsonPlaceholderEvent) __);
}


/// Adds pattern-matching-related methods to [JsonPlaceholderEvent].
extension JsonPlaceholderEventPatterns on JsonPlaceholderEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FetchPosts value)?  fetchPosts,TResult Function( FetchUsers value)?  fetchUsers,TResult Function( FetchComments value)?  fetchComments,TResult Function( FetchTodos value)?  fetchTodos,TResult Function( SearchPosts value)?  searchPosts,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FetchPosts() when fetchPosts != null:
return fetchPosts(_that);case FetchUsers() when fetchUsers != null:
return fetchUsers(_that);case FetchComments() when fetchComments != null:
return fetchComments(_that);case FetchTodos() when fetchTodos != null:
return fetchTodos(_that);case SearchPosts() when searchPosts != null:
return searchPosts(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FetchPosts value)  fetchPosts,required TResult Function( FetchUsers value)  fetchUsers,required TResult Function( FetchComments value)  fetchComments,required TResult Function( FetchTodos value)  fetchTodos,required TResult Function( SearchPosts value)  searchPosts,}){
final _that = this;
switch (_that) {
case FetchPosts():
return fetchPosts(_that);case FetchUsers():
return fetchUsers(_that);case FetchComments():
return fetchComments(_that);case FetchTodos():
return fetchTodos(_that);case SearchPosts():
return searchPosts(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FetchPosts value)?  fetchPosts,TResult? Function( FetchUsers value)?  fetchUsers,TResult? Function( FetchComments value)?  fetchComments,TResult? Function( FetchTodos value)?  fetchTodos,TResult? Function( SearchPosts value)?  searchPosts,}){
final _that = this;
switch (_that) {
case FetchPosts() when fetchPosts != null:
return fetchPosts(_that);case FetchUsers() when fetchUsers != null:
return fetchUsers(_that);case FetchComments() when fetchComments != null:
return fetchComments(_that);case FetchTodos() when fetchTodos != null:
return fetchTodos(_that);case SearchPosts() when searchPosts != null:
return searchPosts(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetchPosts,TResult Function()?  fetchUsers,TResult Function()?  fetchComments,TResult Function()?  fetchTodos,TResult Function( String query)?  searchPosts,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FetchPosts() when fetchPosts != null:
return fetchPosts();case FetchUsers() when fetchUsers != null:
return fetchUsers();case FetchComments() when fetchComments != null:
return fetchComments();case FetchTodos() when fetchTodos != null:
return fetchTodos();case SearchPosts() when searchPosts != null:
return searchPosts(_that.query);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetchPosts,required TResult Function()  fetchUsers,required TResult Function()  fetchComments,required TResult Function()  fetchTodos,required TResult Function( String query)  searchPosts,}) {final _that = this;
switch (_that) {
case FetchPosts():
return fetchPosts();case FetchUsers():
return fetchUsers();case FetchComments():
return fetchComments();case FetchTodos():
return fetchTodos();case SearchPosts():
return searchPosts(_that.query);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetchPosts,TResult? Function()?  fetchUsers,TResult? Function()?  fetchComments,TResult? Function()?  fetchTodos,TResult? Function( String query)?  searchPosts,}) {final _that = this;
switch (_that) {
case FetchPosts() when fetchPosts != null:
return fetchPosts();case FetchUsers() when fetchUsers != null:
return fetchUsers();case FetchComments() when fetchComments != null:
return fetchComments();case FetchTodos() when fetchTodos != null:
return fetchTodos();case SearchPosts() when searchPosts != null:
return searchPosts(_that.query);case _:
  return null;

}
}

}

/// @nodoc


class FetchPosts implements JsonPlaceholderEvent {
  const FetchPosts();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchPosts);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'JsonPlaceholderEvent.fetchPosts()';
}


}




/// @nodoc


class FetchUsers implements JsonPlaceholderEvent {
  const FetchUsers();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchUsers);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'JsonPlaceholderEvent.fetchUsers()';
}


}




/// @nodoc


class FetchComments implements JsonPlaceholderEvent {
  const FetchComments();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchComments);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'JsonPlaceholderEvent.fetchComments()';
}


}




/// @nodoc


class FetchTodos implements JsonPlaceholderEvent {
  const FetchTodos();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchTodos);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'JsonPlaceholderEvent.fetchTodos()';
}


}




/// @nodoc


class SearchPosts implements JsonPlaceholderEvent {
  const SearchPosts(this.query);
  

 final  String query;

/// Create a copy of JsonPlaceholderEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchPostsCopyWith<SearchPosts> get copyWith => _$SearchPostsCopyWithImpl<SearchPosts>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchPosts&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'JsonPlaceholderEvent.searchPosts(query: $query)';
}


}

/// @nodoc
abstract mixin class $SearchPostsCopyWith<$Res> implements $JsonPlaceholderEventCopyWith<$Res> {
  factory $SearchPostsCopyWith(SearchPosts value, $Res Function(SearchPosts) _then) = _$SearchPostsCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$SearchPostsCopyWithImpl<$Res>
    implements $SearchPostsCopyWith<$Res> {
  _$SearchPostsCopyWithImpl(this._self, this._then);

  final SearchPosts _self;
  final $Res Function(SearchPosts) _then;

/// Create a copy of JsonPlaceholderEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(SearchPosts(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
