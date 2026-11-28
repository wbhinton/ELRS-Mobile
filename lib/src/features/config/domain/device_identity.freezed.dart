// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_identity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BackpackIdentity {

 String get ip; DeviceKind? get kind; String? get target; String? get productName; String? get version; DeviceIdentitySource get source;
/// Create a copy of BackpackIdentity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackpackIdentityCopyWith<BackpackIdentity> get copyWith => _$BackpackIdentityCopyWithImpl<BackpackIdentity>(this as BackpackIdentity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BackpackIdentity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackpackIdentity&&(identical(other.ip, _this.ip) || other.ip == _this.ip)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.target, _this.target) || other.target == _this.target)&&(identical(other.productName, _this.productName) || other.productName == _this.productName)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.source, _this.source) || other.source == _this.source));
}


@override
int get hashCode {
  final _this = this as BackpackIdentity;
  return Object.hash(runtimeType,_this.ip,_this.kind,_this.target,_this.productName,_this.version,_this.source);
}

@override
String toString() {
  final _this = this as BackpackIdentity;
  return 'BackpackIdentity(ip: ${_this.ip}, kind: ${_this.kind}, target: ${_this.target}, productName: ${_this.productName}, version: ${_this.version}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $BackpackIdentityCopyWith<$Res>  {
  factory $BackpackIdentityCopyWith(BackpackIdentity value, $Res Function(BackpackIdentity) _then) = _$BackpackIdentityCopyWithImpl;
@useResult
$Res call({
 String ip, DeviceKind? kind, String? target, String? productName, String? version, DeviceIdentitySource source
});




}
/// @nodoc
class _$BackpackIdentityCopyWithImpl<$Res>
    implements $BackpackIdentityCopyWith<$Res> {
  _$BackpackIdentityCopyWithImpl(this._self, this._then);

  final BackpackIdentity _self;
  final $Res Function(BackpackIdentity) _then;

/// Create a copy of BackpackIdentity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ip = null,Object? kind = freezed,Object? target = freezed,Object? productName = freezed,Object? version = freezed,Object? source = null,}) {
  return _then(BackpackIdentity(
ip: null == ip ? _self.ip : ip // ignore: cast_nullable_to_non_nullable
as String,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DeviceKind?,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as DeviceIdentitySource,
  ));
}

}


/// Adds pattern-matching-related methods to [BackpackIdentity].
extension BackpackIdentityPatterns on BackpackIdentity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackpackIdentity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackpackIdentity() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackpackIdentity value)  $default,){
final _that = this;
switch (_that) {
case _BackpackIdentity():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackpackIdentity value)?  $default,){
final _that = this;
switch (_that) {
case _BackpackIdentity() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ip,  DeviceKind? kind,  String? target,  String? productName,  String? version,  DeviceIdentitySource source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackpackIdentity() when $default != null:
return $default(_that.ip,_that.kind,_that.target,_that.productName,_that.version,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ip,  DeviceKind? kind,  String? target,  String? productName,  String? version,  DeviceIdentitySource source)  $default,) {final _that = this;
switch (_that) {
case _BackpackIdentity():
return $default(_that.ip,_that.kind,_that.target,_that.productName,_that.version,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ip,  DeviceKind? kind,  String? target,  String? productName,  String? version,  DeviceIdentitySource source)?  $default,) {final _that = this;
switch (_that) {
case _BackpackIdentity() when $default != null:
return $default(_that.ip,_that.kind,_that.target,_that.productName,_that.version,_that.source);case _:
  return null;

}
}

}

/// @nodoc


class _BackpackIdentity implements BackpackIdentity {
  const _BackpackIdentity({required this.ip, this.kind, this.target, this.productName, this.version, required this.source});
  

@override final  String ip;
@override final  DeviceKind? kind;
@override final  String? target;
@override final  String? productName;
@override final  String? version;
@override final  DeviceIdentitySource source;

/// Create a copy of BackpackIdentity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackpackIdentityCopyWith<_BackpackIdentity> get copyWith => __$BackpackIdentityCopyWithImpl<_BackpackIdentity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackpackIdentity&&(identical(other.ip, ip) || other.ip == ip)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.target, target) || other.target == target)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.version, version) || other.version == version)&&(identical(other.source, source) || other.source == source));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ip,kind,target,productName,version,source);
}

@override
String toString() {
    return 'BackpackIdentity(ip: $ip, kind: $kind, target: $target, productName: $productName, version: $version, source: $source)';
}


}

/// @nodoc
abstract mixin class _$BackpackIdentityCopyWith<$Res> implements $BackpackIdentityCopyWith<$Res> {
  factory _$BackpackIdentityCopyWith(_BackpackIdentity value, $Res Function(_BackpackIdentity) _then) = __$BackpackIdentityCopyWithImpl;
@override @useResult
$Res call({
 String ip, DeviceKind? kind, String? target, String? productName, String? version, DeviceIdentitySource source
});




}
/// @nodoc
class __$BackpackIdentityCopyWithImpl<$Res>
    implements _$BackpackIdentityCopyWith<$Res> {
  __$BackpackIdentityCopyWithImpl(this._self, this._then);

  final _BackpackIdentity _self;
  final $Res Function(_BackpackIdentity) _then;

/// Create a copy of BackpackIdentity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ip = null,Object? kind = freezed,Object? target = freezed,Object? productName = freezed,Object? version = freezed,Object? source = null,}) {
  return _then(_BackpackIdentity(
ip: null == ip ? _self.ip : ip // ignore: cast_nullable_to_non_nullable
as String,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DeviceKind?,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as DeviceIdentitySource,
  ));
}


}

// dart format on
