// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backpack_release.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BackpackRelease {

 String get version; String get hash;
/// Create a copy of BackpackRelease
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackpackReleaseCopyWith<BackpackRelease> get copyWith => _$BackpackReleaseCopyWithImpl<BackpackRelease>(this as BackpackRelease, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BackpackRelease;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackpackRelease&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.hash, _this.hash) || other.hash == _this.hash));
}


@override
int get hashCode {
  final _this = this as BackpackRelease;
  return Object.hash(runtimeType,_this.version,_this.hash);
}

@override
String toString() {
  final _this = this as BackpackRelease;
  return 'BackpackRelease(version: ${_this.version}, hash: ${_this.hash})';
}


}

/// @nodoc
abstract mixin class $BackpackReleaseCopyWith<$Res>  {
  factory $BackpackReleaseCopyWith(BackpackRelease value, $Res Function(BackpackRelease) _then) = _$BackpackReleaseCopyWithImpl;
@useResult
$Res call({
 String version, String hash
});




}
/// @nodoc
class _$BackpackReleaseCopyWithImpl<$Res>
    implements $BackpackReleaseCopyWith<$Res> {
  _$BackpackReleaseCopyWithImpl(this._self, this._then);

  final BackpackRelease _self;
  final $Res Function(BackpackRelease) _then;

/// Create a copy of BackpackRelease
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? hash = null,}) {
  return _then(BackpackRelease(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BackpackRelease].
extension BackpackReleasePatterns on BackpackRelease {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackpackRelease value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackpackRelease() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackpackRelease value)  $default,){
final _that = this;
switch (_that) {
case _BackpackRelease():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackpackRelease value)?  $default,){
final _that = this;
switch (_that) {
case _BackpackRelease() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String version,  String hash)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackpackRelease() when $default != null:
return $default(_that.version,_that.hash);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String version,  String hash)  $default,) {final _that = this;
switch (_that) {
case _BackpackRelease():
return $default(_that.version,_that.hash);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String version,  String hash)?  $default,) {final _that = this;
switch (_that) {
case _BackpackRelease() when $default != null:
return $default(_that.version,_that.hash);case _:
  return null;

}
}

}

/// @nodoc


class _BackpackRelease implements BackpackRelease {
  const _BackpackRelease({required this.version, required this.hash});
  

@override final  String version;
@override final  String hash;

/// Create a copy of BackpackRelease
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackpackReleaseCopyWith<_BackpackRelease> get copyWith => __$BackpackReleaseCopyWithImpl<_BackpackRelease>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackpackRelease&&(identical(other.version, version) || other.version == version)&&(identical(other.hash, hash) || other.hash == hash));
}


@override
int get hashCode {
    return Object.hash(runtimeType,version,hash);
}

@override
String toString() {
    return 'BackpackRelease(version: $version, hash: $hash)';
}


}

/// @nodoc
abstract mixin class _$BackpackReleaseCopyWith<$Res> implements $BackpackReleaseCopyWith<$Res> {
  factory _$BackpackReleaseCopyWith(_BackpackRelease value, $Res Function(_BackpackRelease) _then) = __$BackpackReleaseCopyWithImpl;
@override @useResult
$Res call({
 String version, String hash
});




}
/// @nodoc
class __$BackpackReleaseCopyWithImpl<$Res>
    implements _$BackpackReleaseCopyWith<$Res> {
  __$BackpackReleaseCopyWithImpl(this._self, this._then);

  final _BackpackRelease _self;
  final $Res Function(_BackpackRelease) _then;

/// Create a copy of BackpackRelease
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? hash = null,}) {
  return _then(_BackpackRelease(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
