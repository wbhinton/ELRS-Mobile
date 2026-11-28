// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backpack_releases_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BackpackReleasesState {

/// Online releases at or above the minimum, newest first. Empty offline.
 List<BackpackRelease> get releases; List<String> get cachedVersions;/// Newest online release, or the newest cached one while offline.
 String? get selectedVersion; bool get isLoading; bool get isOffline; Map<String, double> get downloadProgress;/// Size of Backpack cache entries only.
 double get cacheSizeMb; FirmwareManagerError? get error;
/// Create a copy of BackpackReleasesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackpackReleasesStateCopyWith<BackpackReleasesState> get copyWith => _$BackpackReleasesStateCopyWithImpl<BackpackReleasesState>(this as BackpackReleasesState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BackpackReleasesState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackpackReleasesState&&const DeepCollectionEquality().equals(other.releases, _this.releases)&&const DeepCollectionEquality().equals(other.cachedVersions, _this.cachedVersions)&&(identical(other.selectedVersion, _this.selectedVersion) || other.selectedVersion == _this.selectedVersion)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isOffline, _this.isOffline) || other.isOffline == _this.isOffline)&&const DeepCollectionEquality().equals(other.downloadProgress, _this.downloadProgress)&&(identical(other.cacheSizeMb, _this.cacheSizeMb) || other.cacheSizeMb == _this.cacheSizeMb)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as BackpackReleasesState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.releases),const DeepCollectionEquality().hash(_this.cachedVersions),_this.selectedVersion,_this.isLoading,_this.isOffline,const DeepCollectionEquality().hash(_this.downloadProgress),_this.cacheSizeMb,_this.error);
}

@override
String toString() {
  final _this = this as BackpackReleasesState;
  return 'BackpackReleasesState(releases: ${_this.releases}, cachedVersions: ${_this.cachedVersions}, selectedVersion: ${_this.selectedVersion}, isLoading: ${_this.isLoading}, isOffline: ${_this.isOffline}, downloadProgress: ${_this.downloadProgress}, cacheSizeMb: ${_this.cacheSizeMb}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $BackpackReleasesStateCopyWith<$Res>  {
  factory $BackpackReleasesStateCopyWith(BackpackReleasesState value, $Res Function(BackpackReleasesState) _then) = _$BackpackReleasesStateCopyWithImpl;
@useResult
$Res call({
 List<BackpackRelease> releases, List<String> cachedVersions, String? selectedVersion, bool isLoading, bool isOffline, Map<String, double> downloadProgress, double cacheSizeMb, FirmwareManagerError? error
});




}
/// @nodoc
class _$BackpackReleasesStateCopyWithImpl<$Res>
    implements $BackpackReleasesStateCopyWith<$Res> {
  _$BackpackReleasesStateCopyWithImpl(this._self, this._then);

  final BackpackReleasesState _self;
  final $Res Function(BackpackReleasesState) _then;

/// Create a copy of BackpackReleasesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? releases = null,Object? cachedVersions = null,Object? selectedVersion = freezed,Object? isLoading = null,Object? isOffline = null,Object? downloadProgress = null,Object? cacheSizeMb = null,Object? error = freezed,}) {
  return _then(BackpackReleasesState(
releases: null == releases ? _self.releases : releases // ignore: cast_nullable_to_non_nullable
as List<BackpackRelease>,cachedVersions: null == cachedVersions ? _self.cachedVersions : cachedVersions // ignore: cast_nullable_to_non_nullable
as List<String>,selectedVersion: freezed == selectedVersion ? _self.selectedVersion : selectedVersion // ignore: cast_nullable_to_non_nullable
as String?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,downloadProgress: null == downloadProgress ? _self.downloadProgress : downloadProgress // ignore: cast_nullable_to_non_nullable
as Map<String, double>,cacheSizeMb: null == cacheSizeMb ? _self.cacheSizeMb : cacheSizeMb // ignore: cast_nullable_to_non_nullable
as double,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as FirmwareManagerError?,
  ));
}

}


/// Adds pattern-matching-related methods to [BackpackReleasesState].
extension BackpackReleasesStatePatterns on BackpackReleasesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackpackReleasesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackpackReleasesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackpackReleasesState value)  $default,){
final _that = this;
switch (_that) {
case _BackpackReleasesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackpackReleasesState value)?  $default,){
final _that = this;
switch (_that) {
case _BackpackReleasesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<BackpackRelease> releases,  List<String> cachedVersions,  String? selectedVersion,  bool isLoading,  bool isOffline,  Map<String, double> downloadProgress,  double cacheSizeMb,  FirmwareManagerError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackpackReleasesState() when $default != null:
return $default(_that.releases,_that.cachedVersions,_that.selectedVersion,_that.isLoading,_that.isOffline,_that.downloadProgress,_that.cacheSizeMb,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<BackpackRelease> releases,  List<String> cachedVersions,  String? selectedVersion,  bool isLoading,  bool isOffline,  Map<String, double> downloadProgress,  double cacheSizeMb,  FirmwareManagerError? error)  $default,) {final _that = this;
switch (_that) {
case _BackpackReleasesState():
return $default(_that.releases,_that.cachedVersions,_that.selectedVersion,_that.isLoading,_that.isOffline,_that.downloadProgress,_that.cacheSizeMb,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<BackpackRelease> releases,  List<String> cachedVersions,  String? selectedVersion,  bool isLoading,  bool isOffline,  Map<String, double> downloadProgress,  double cacheSizeMb,  FirmwareManagerError? error)?  $default,) {final _that = this;
switch (_that) {
case _BackpackReleasesState() when $default != null:
return $default(_that.releases,_that.cachedVersions,_that.selectedVersion,_that.isLoading,_that.isOffline,_that.downloadProgress,_that.cacheSizeMb,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _BackpackReleasesState implements BackpackReleasesState {
  const _BackpackReleasesState({ List<BackpackRelease> releases = const [],  List<String> cachedVersions = const [], this.selectedVersion, this.isLoading = false, this.isOffline = false,  Map<String, double> downloadProgress = const {}, this.cacheSizeMb = 0.0, this.error}): _releases = releases,_cachedVersions = cachedVersions,_downloadProgress = downloadProgress;
  

/// Online releases at or above the minimum, newest first. Empty offline.
 final  List<BackpackRelease> _releases;
/// Online releases at or above the minimum, newest first. Empty offline.
@override@JsonKey() List<BackpackRelease> get releases {
  if (_releases is EqualUnmodifiableListView) return _releases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_releases);
}

 final  List<String> _cachedVersions;
@override@JsonKey() List<String> get cachedVersions {
  if (_cachedVersions is EqualUnmodifiableListView) return _cachedVersions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cachedVersions);
}

/// Newest online release, or the newest cached one while offline.
@override final  String? selectedVersion;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isOffline;
 final  Map<String, double> _downloadProgress;
@override@JsonKey() Map<String, double> get downloadProgress {
  if (_downloadProgress is EqualUnmodifiableMapView) return _downloadProgress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_downloadProgress);
}

/// Size of Backpack cache entries only.
@override@JsonKey() final  double cacheSizeMb;
@override final  FirmwareManagerError? error;

/// Create a copy of BackpackReleasesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackpackReleasesStateCopyWith<_BackpackReleasesState> get copyWith => __$BackpackReleasesStateCopyWithImpl<_BackpackReleasesState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackpackReleasesState&&const DeepCollectionEquality().equals(other.releases, _releases)&&const DeepCollectionEquality().equals(other.cachedVersions, _cachedVersions)&&(identical(other.selectedVersion, selectedVersion) || other.selectedVersion == selectedVersion)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isOffline, isOffline) || other.isOffline == isOffline)&&const DeepCollectionEquality().equals(other.downloadProgress, _downloadProgress)&&(identical(other.cacheSizeMb, cacheSizeMb) || other.cacheSizeMb == cacheSizeMb)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_releases),const DeepCollectionEquality().hash(_cachedVersions),selectedVersion,isLoading,isOffline,const DeepCollectionEquality().hash(_downloadProgress),cacheSizeMb,error);
}

@override
String toString() {
    return 'BackpackReleasesState(releases: $releases, cachedVersions: $cachedVersions, selectedVersion: $selectedVersion, isLoading: $isLoading, isOffline: $isOffline, downloadProgress: $downloadProgress, cacheSizeMb: $cacheSizeMb, error: $error)';
}


}

/// @nodoc
abstract mixin class _$BackpackReleasesStateCopyWith<$Res> implements $BackpackReleasesStateCopyWith<$Res> {
  factory _$BackpackReleasesStateCopyWith(_BackpackReleasesState value, $Res Function(_BackpackReleasesState) _then) = __$BackpackReleasesStateCopyWithImpl;
@override @useResult
$Res call({
 List<BackpackRelease> releases, List<String> cachedVersions, String? selectedVersion, bool isLoading, bool isOffline, Map<String, double> downloadProgress, double cacheSizeMb, FirmwareManagerError? error
});




}
/// @nodoc
class __$BackpackReleasesStateCopyWithImpl<$Res>
    implements _$BackpackReleasesStateCopyWith<$Res> {
  __$BackpackReleasesStateCopyWithImpl(this._self, this._then);

  final _BackpackReleasesState _self;
  final $Res Function(_BackpackReleasesState) _then;

/// Create a copy of BackpackReleasesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? releases = null,Object? cachedVersions = null,Object? selectedVersion = freezed,Object? isLoading = null,Object? isOffline = null,Object? downloadProgress = null,Object? cacheSizeMb = null,Object? error = freezed,}) {
  return _then(_BackpackReleasesState(
releases: null == releases ? _self._releases : releases // ignore: cast_nullable_to_non_nullable
as List<BackpackRelease>,cachedVersions: null == cachedVersions ? _self._cachedVersions : cachedVersions // ignore: cast_nullable_to_non_nullable
as List<String>,selectedVersion: freezed == selectedVersion ? _self.selectedVersion : selectedVersion // ignore: cast_nullable_to_non_nullable
as String?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,downloadProgress: null == downloadProgress ? _self._downloadProgress : downloadProgress // ignore: cast_nullable_to_non_nullable
as Map<String, double>,cacheSizeMb: null == cacheSizeMb ? _self.cacheSizeMb : cacheSizeMb // ignore: cast_nullable_to_non_nullable
as double,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as FirmwareManagerError?,
  ));
}


}

// dart format on
