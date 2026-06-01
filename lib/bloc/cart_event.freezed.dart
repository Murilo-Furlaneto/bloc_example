// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CartEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CartEvent()';
}


}

/// @nodoc
class $CartEventCopyWith<$Res>  {
$CartEventCopyWith(CartEvent _, $Res Function(CartEvent) __);
}


/// Adds pattern-matching-related methods to [CartEvent].
extension CartEventPatterns on CartEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CartEventAddProduct value)?  addProduct,TResult Function( CartEventRemoveProduct value)?  removeProduct,TResult Function( CartEventUpdateProduct value)?  updateProduct,TResult Function( CartEventClearCart value)?  clearCart,TResult Function( CartEventCalculateTotal value)?  calculateTotal,TResult Function( CartEventLoadCart value)?  loadCart,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CartEventAddProduct() when addProduct != null:
return addProduct(_that);case CartEventRemoveProduct() when removeProduct != null:
return removeProduct(_that);case CartEventUpdateProduct() when updateProduct != null:
return updateProduct(_that);case CartEventClearCart() when clearCart != null:
return clearCart(_that);case CartEventCalculateTotal() when calculateTotal != null:
return calculateTotal(_that);case CartEventLoadCart() when loadCart != null:
return loadCart(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CartEventAddProduct value)  addProduct,required TResult Function( CartEventRemoveProduct value)  removeProduct,required TResult Function( CartEventUpdateProduct value)  updateProduct,required TResult Function( CartEventClearCart value)  clearCart,required TResult Function( CartEventCalculateTotal value)  calculateTotal,required TResult Function( CartEventLoadCart value)  loadCart,}){
final _that = this;
switch (_that) {
case CartEventAddProduct():
return addProduct(_that);case CartEventRemoveProduct():
return removeProduct(_that);case CartEventUpdateProduct():
return updateProduct(_that);case CartEventClearCart():
return clearCart(_that);case CartEventCalculateTotal():
return calculateTotal(_that);case CartEventLoadCart():
return loadCart(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CartEventAddProduct value)?  addProduct,TResult? Function( CartEventRemoveProduct value)?  removeProduct,TResult? Function( CartEventUpdateProduct value)?  updateProduct,TResult? Function( CartEventClearCart value)?  clearCart,TResult? Function( CartEventCalculateTotal value)?  calculateTotal,TResult? Function( CartEventLoadCart value)?  loadCart,}){
final _that = this;
switch (_that) {
case CartEventAddProduct() when addProduct != null:
return addProduct(_that);case CartEventRemoveProduct() when removeProduct != null:
return removeProduct(_that);case CartEventUpdateProduct() when updateProduct != null:
return updateProduct(_that);case CartEventClearCart() when clearCart != null:
return clearCart(_that);case CartEventCalculateTotal() when calculateTotal != null:
return calculateTotal(_that);case CartEventLoadCart() when loadCart != null:
return loadCart(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Products product)?  addProduct,TResult Function( Products product)?  removeProduct,TResult Function( Products product)?  updateProduct,TResult Function()?  clearCart,TResult Function()?  calculateTotal,TResult Function()?  loadCart,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CartEventAddProduct() when addProduct != null:
return addProduct(_that.product);case CartEventRemoveProduct() when removeProduct != null:
return removeProduct(_that.product);case CartEventUpdateProduct() when updateProduct != null:
return updateProduct(_that.product);case CartEventClearCart() when clearCart != null:
return clearCart();case CartEventCalculateTotal() when calculateTotal != null:
return calculateTotal();case CartEventLoadCart() when loadCart != null:
return loadCart();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Products product)  addProduct,required TResult Function( Products product)  removeProduct,required TResult Function( Products product)  updateProduct,required TResult Function()  clearCart,required TResult Function()  calculateTotal,required TResult Function()  loadCart,}) {final _that = this;
switch (_that) {
case CartEventAddProduct():
return addProduct(_that.product);case CartEventRemoveProduct():
return removeProduct(_that.product);case CartEventUpdateProduct():
return updateProduct(_that.product);case CartEventClearCart():
return clearCart();case CartEventCalculateTotal():
return calculateTotal();case CartEventLoadCart():
return loadCart();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Products product)?  addProduct,TResult? Function( Products product)?  removeProduct,TResult? Function( Products product)?  updateProduct,TResult? Function()?  clearCart,TResult? Function()?  calculateTotal,TResult? Function()?  loadCart,}) {final _that = this;
switch (_that) {
case CartEventAddProduct() when addProduct != null:
return addProduct(_that.product);case CartEventRemoveProduct() when removeProduct != null:
return removeProduct(_that.product);case CartEventUpdateProduct() when updateProduct != null:
return updateProduct(_that.product);case CartEventClearCart() when clearCart != null:
return clearCart();case CartEventCalculateTotal() when calculateTotal != null:
return calculateTotal();case CartEventLoadCart() when loadCart != null:
return loadCart();case _:
  return null;

}
}

}

/// @nodoc


class CartEventAddProduct implements CartEvent {
  const CartEventAddProduct(this.product);
  

 final  Products product;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartEventAddProductCopyWith<CartEventAddProduct> get copyWith => _$CartEventAddProductCopyWithImpl<CartEventAddProduct>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartEventAddProduct&&(identical(other.product, product) || other.product == product));
}


@override
int get hashCode => Object.hash(runtimeType,product);

@override
String toString() {
  return 'CartEvent.addProduct(product: $product)';
}


}

/// @nodoc
abstract mixin class $CartEventAddProductCopyWith<$Res> implements $CartEventCopyWith<$Res> {
  factory $CartEventAddProductCopyWith(CartEventAddProduct value, $Res Function(CartEventAddProduct) _then) = _$CartEventAddProductCopyWithImpl;
@useResult
$Res call({
 Products product
});




}
/// @nodoc
class _$CartEventAddProductCopyWithImpl<$Res>
    implements $CartEventAddProductCopyWith<$Res> {
  _$CartEventAddProductCopyWithImpl(this._self, this._then);

  final CartEventAddProduct _self;
  final $Res Function(CartEventAddProduct) _then;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? product = null,}) {
  return _then(CartEventAddProduct(
null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Products,
  ));
}


}

/// @nodoc


class CartEventRemoveProduct implements CartEvent {
  const CartEventRemoveProduct(this.product);
  

 final  Products product;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartEventRemoveProductCopyWith<CartEventRemoveProduct> get copyWith => _$CartEventRemoveProductCopyWithImpl<CartEventRemoveProduct>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartEventRemoveProduct&&(identical(other.product, product) || other.product == product));
}


@override
int get hashCode => Object.hash(runtimeType,product);

@override
String toString() {
  return 'CartEvent.removeProduct(product: $product)';
}


}

/// @nodoc
abstract mixin class $CartEventRemoveProductCopyWith<$Res> implements $CartEventCopyWith<$Res> {
  factory $CartEventRemoveProductCopyWith(CartEventRemoveProduct value, $Res Function(CartEventRemoveProduct) _then) = _$CartEventRemoveProductCopyWithImpl;
@useResult
$Res call({
 Products product
});




}
/// @nodoc
class _$CartEventRemoveProductCopyWithImpl<$Res>
    implements $CartEventRemoveProductCopyWith<$Res> {
  _$CartEventRemoveProductCopyWithImpl(this._self, this._then);

  final CartEventRemoveProduct _self;
  final $Res Function(CartEventRemoveProduct) _then;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? product = null,}) {
  return _then(CartEventRemoveProduct(
null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Products,
  ));
}


}

/// @nodoc


class CartEventUpdateProduct implements CartEvent {
  const CartEventUpdateProduct(this.product);
  

 final  Products product;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartEventUpdateProductCopyWith<CartEventUpdateProduct> get copyWith => _$CartEventUpdateProductCopyWithImpl<CartEventUpdateProduct>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartEventUpdateProduct&&(identical(other.product, product) || other.product == product));
}


@override
int get hashCode => Object.hash(runtimeType,product);

@override
String toString() {
  return 'CartEvent.updateProduct(product: $product)';
}


}

/// @nodoc
abstract mixin class $CartEventUpdateProductCopyWith<$Res> implements $CartEventCopyWith<$Res> {
  factory $CartEventUpdateProductCopyWith(CartEventUpdateProduct value, $Res Function(CartEventUpdateProduct) _then) = _$CartEventUpdateProductCopyWithImpl;
@useResult
$Res call({
 Products product
});




}
/// @nodoc
class _$CartEventUpdateProductCopyWithImpl<$Res>
    implements $CartEventUpdateProductCopyWith<$Res> {
  _$CartEventUpdateProductCopyWithImpl(this._self, this._then);

  final CartEventUpdateProduct _self;
  final $Res Function(CartEventUpdateProduct) _then;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? product = null,}) {
  return _then(CartEventUpdateProduct(
null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Products,
  ));
}


}

/// @nodoc


class CartEventClearCart implements CartEvent {
  const CartEventClearCart();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartEventClearCart);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CartEvent.clearCart()';
}


}




/// @nodoc


class CartEventCalculateTotal implements CartEvent {
  const CartEventCalculateTotal();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartEventCalculateTotal);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CartEvent.calculateTotal()';
}


}




/// @nodoc


class CartEventLoadCart implements CartEvent {
  const CartEventLoadCart();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartEventLoadCart);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CartEvent.loadCart()';
}


}




// dart format on
