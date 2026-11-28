// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backpack_target.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BackpackTarget {

 String get vendorKey; String get vendorName; DeviceKind get kind; String get targetKey; String get productName; String get firmware; String get platform; List<String> get uploadMethods;
/// Create a copy of BackpackTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackpackTargetCopyWith<BackpackTarget> get copyWith => _$BackpackTargetCopyWithImpl<BackpackTarget>(this as BackpackTarget, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BackpackTarget;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackpackTarget&&(identical(other.vendorKey, _this.vendorKey) || other.vendorKey == _this.vendorKey)&&(identical(other.vendorName, _this.vendorName) || other.vendorName == _this.vendorName)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.targetKey, _this.targetKey) || other.targetKey == _this.targetKey)&&(identical(other.productName, _this.productName) || other.productName == _this.productName)&&(identical(other.firmware, _this.firmware) || other.firmware == _this.firmware)&&(identical(other.platform, _this.platform) || other.platform == _this.platform)&&const DeepCollectionEquality().equals(other.uploadMethods, _this.uploadMethods));
}


@override
int get hashCode {
  final _this = this as BackpackTarget;
  return Object.hash(runtimeType,_this.vendorKey,_this.vendorName,_this.kind,_this.targetKey,_this.productName,_this.firmware,_this.platform,const DeepCollectionEquality().hash(_this.uploadMethods));
}

@override
String toString() {
  final _this = this as BackpackTarget;
  return 'BackpackTarget(vendorKey: ${_this.vendorKey}, vendorName: ${_this.vendorName}, kind: ${_this.kind}, targetKey: ${_this.targetKey}, productName: ${_this.productName}, firmware: ${_this.firmware}, platform: ${_this.platform}, uploadMethods: ${_this.uploadMethods})';
}


}

/// @nodoc
abstract mixin class $BackpackTargetCopyWith<$Res>  {
  factory $BackpackTargetCopyWith(BackpackTarget value, $Res Function(BackpackTarget) _then) = _$BackpackTargetCopyWithImpl;
@useResult
$Res call({
 String vendorKey, String vendorName, DeviceKind kind, String targetKey, String productName, String firmware, String platform, List<String> uploadMethods
});




}
/// @nodoc
class _$BackpackTargetCopyWithImpl<$Res>
    implements $BackpackTargetCopyWith<$Res> {
  _$BackpackTargetCopyWithImpl(this._self, this._then);

  final BackpackTarget _self;
  final $Res Function(BackpackTarget) _then;

/// Create a copy of BackpackTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vendorKey = null,Object? vendorName = null,Object? kind = null,Object? targetKey = null,Object? productName = null,Object? firmware = null,Object? platform = null,Object? uploadMethods = null,}) {
  return _then(BackpackTarget(
vendorKey: null == vendorKey ? _self.vendorKey : vendorKey // ignore: cast_nullable_to_non_nullable
as String,vendorName: null == vendorName ? _self.vendorName : vendorName // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DeviceKind,targetKey: null == targetKey ? _self.targetKey : targetKey // ignore: cast_nullable_to_non_nullable
as String,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,firmware: null == firmware ? _self.firmware : firmware // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,uploadMethods: null == uploadMethods ? _self.uploadMethods : uploadMethods // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BackpackTarget].
extension BackpackTargetPatterns on BackpackTarget {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackpackTarget value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackpackTarget() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackpackTarget value)  $default,){
final _that = this;
switch (_that) {
case _BackpackTarget():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackpackTarget value)?  $default,){
final _that = this;
switch (_that) {
case _BackpackTarget() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String vendorKey,  String vendorName,  DeviceKind kind,  String targetKey,  String productName,  String firmware,  String platform,  List<String> uploadMethods)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackpackTarget() when $default != null:
return $default(_that.vendorKey,_that.vendorName,_that.kind,_that.targetKey,_that.productName,_that.firmware,_that.platform,_that.uploadMethods);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String vendorKey,  String vendorName,  DeviceKind kind,  String targetKey,  String productName,  String firmware,  String platform,  List<String> uploadMethods)  $default,) {final _that = this;
switch (_that) {
case _BackpackTarget():
return $default(_that.vendorKey,_that.vendorName,_that.kind,_that.targetKey,_that.productName,_that.firmware,_that.platform,_that.uploadMethods);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String vendorKey,  String vendorName,  DeviceKind kind,  String targetKey,  String productName,  String firmware,  String platform,  List<String> uploadMethods)?  $default,) {final _that = this;
switch (_that) {
case _BackpackTarget() when $default != null:
return $default(_that.vendorKey,_that.vendorName,_that.kind,_that.targetKey,_that.productName,_that.firmware,_that.platform,_that.uploadMethods);case _:
  return null;

}
}

}

/// @nodoc


class _BackpackTarget extends BackpackTarget {
  const _BackpackTarget({required this.vendorKey, required this.vendorName, required this.kind, required this.targetKey, required this.productName, required this.firmware, required this.platform, required  List<String> uploadMethods}): _uploadMethods = uploadMethods,super._();
  

@override final  String vendorKey;
@override final  String vendorName;
@override final  DeviceKind kind;
@override final  String targetKey;
@override final  String productName;
@override final  String firmware;
@override final  String platform;
 final  List<String> _uploadMethods;
@override List<String> get uploadMethods {
  if (_uploadMethods is EqualUnmodifiableListView) return _uploadMethods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_uploadMethods);
}


/// Create a copy of BackpackTarget
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackpackTargetCopyWith<_BackpackTarget> get copyWith => __$BackpackTargetCopyWithImpl<_BackpackTarget>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackpackTarget&&(identical(other.vendorKey, vendorKey) || other.vendorKey == vendorKey)&&(identical(other.vendorName, vendorName) || other.vendorName == vendorName)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.targetKey, targetKey) || other.targetKey == targetKey)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.firmware, firmware) || other.firmware == firmware)&&(identical(other.platform, platform) || other.platform == platform)&&const DeepCollectionEquality().equals(other.uploadMethods, _uploadMethods));
}


@override
int get hashCode {
    return Object.hash(runtimeType,vendorKey,vendorName,kind,targetKey,productName,firmware,platform,const DeepCollectionEquality().hash(_uploadMethods));
}

@override
String toString() {
    return 'BackpackTarget(vendorKey: $vendorKey, vendorName: $vendorName, kind: $kind, targetKey: $targetKey, productName: $productName, firmware: $firmware, platform: $platform, uploadMethods: $uploadMethods)';
}


}

/// @nodoc
abstract mixin class _$BackpackTargetCopyWith<$Res> implements $BackpackTargetCopyWith<$Res> {
  factory _$BackpackTargetCopyWith(_BackpackTarget value, $Res Function(_BackpackTarget) _then) = __$BackpackTargetCopyWithImpl;
@override @useResult
$Res call({
 String vendorKey, String vendorName, DeviceKind kind, String targetKey, String productName, String firmware, String platform, List<String> uploadMethods
});




}
/// @nodoc
class __$BackpackTargetCopyWithImpl<$Res>
    implements _$BackpackTargetCopyWith<$Res> {
  __$BackpackTargetCopyWithImpl(this._self, this._then);

  final _BackpackTarget _self;
  final $Res Function(_BackpackTarget) _then;

/// Create a copy of BackpackTarget
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vendorKey = null,Object? vendorName = null,Object? kind = null,Object? targetKey = null,Object? productName = null,Object? firmware = null,Object? platform = null,Object? uploadMethods = null,}) {
  return _then(_BackpackTarget(
vendorKey: null == vendorKey ? _self.vendorKey : vendorKey // ignore: cast_nullable_to_non_nullable
as String,vendorName: null == vendorName ? _self.vendorName : vendorName // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DeviceKind,targetKey: null == targetKey ? _self.targetKey : targetKey // ignore: cast_nullable_to_non_nullable
as String,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,firmware: null == firmware ? _self.firmware : firmware // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,uploadMethods: null == uploadMethods ? _self._uploadMethods : uploadMethods // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
