// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backpack_flash_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BackpackFlashState implements DiagnosticableTreeMixin {

 DeviceKind get selectedKind; String? get selectedVendor; BackpackTarget? get selectedTarget;/// True while [selectedTarget] was filled in from the connected Backpack
/// rather than picked by the pilot. Only an auto-filled target is
/// replaced when a different Backpack connects.
 bool get targetAutoSelected; String? get selectedVersion;/// Every entry of the selected release's catalog, any kind.
 List<BackpackTarget> get catalog; BackpackFlashStatus get status; double get progress; FlashError? get error;/// Set while [status] is `awaitingConfirmation`.
 BackpackPendingCheck? get pendingCheck; FieldValidationError? get bindPhraseError; FieldValidationError? get wifiSsidError; FieldValidationError? get wifiPasswordError; String? get autosavingField;
/// Create a copy of BackpackFlashState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackpackFlashStateCopyWith<BackpackFlashState> get copyWith => _$BackpackFlashStateCopyWithImpl<BackpackFlashState>(this as BackpackFlashState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as BackpackFlashState;
  properties
    ..add(DiagnosticsProperty('type', 'BackpackFlashState'))
    ..add(DiagnosticsProperty('selectedKind', _this.selectedKind))..add(DiagnosticsProperty('selectedVendor', _this.selectedVendor))..add(DiagnosticsProperty('selectedTarget', _this.selectedTarget))..add(DiagnosticsProperty('targetAutoSelected', _this.targetAutoSelected))..add(DiagnosticsProperty('selectedVersion', _this.selectedVersion))..add(DiagnosticsProperty('catalog', _this.catalog))..add(DiagnosticsProperty('status', _this.status))..add(DiagnosticsProperty('progress', _this.progress))..add(DiagnosticsProperty('error', _this.error))..add(DiagnosticsProperty('pendingCheck', _this.pendingCheck))..add(DiagnosticsProperty('bindPhraseError', _this.bindPhraseError))..add(DiagnosticsProperty('wifiSsidError', _this.wifiSsidError))..add(DiagnosticsProperty('wifiPasswordError', _this.wifiPasswordError))..add(DiagnosticsProperty('autosavingField', _this.autosavingField));
}

@override
bool operator ==(Object other) {
  final _this = this as BackpackFlashState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackpackFlashState&&(identical(other.selectedKind, _this.selectedKind) || other.selectedKind == _this.selectedKind)&&(identical(other.selectedVendor, _this.selectedVendor) || other.selectedVendor == _this.selectedVendor)&&(identical(other.selectedTarget, _this.selectedTarget) || other.selectedTarget == _this.selectedTarget)&&(identical(other.targetAutoSelected, _this.targetAutoSelected) || other.targetAutoSelected == _this.targetAutoSelected)&&(identical(other.selectedVersion, _this.selectedVersion) || other.selectedVersion == _this.selectedVersion)&&const DeepCollectionEquality().equals(other.catalog, _this.catalog)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.pendingCheck, _this.pendingCheck) || other.pendingCheck == _this.pendingCheck)&&(identical(other.bindPhraseError, _this.bindPhraseError) || other.bindPhraseError == _this.bindPhraseError)&&(identical(other.wifiSsidError, _this.wifiSsidError) || other.wifiSsidError == _this.wifiSsidError)&&(identical(other.wifiPasswordError, _this.wifiPasswordError) || other.wifiPasswordError == _this.wifiPasswordError)&&(identical(other.autosavingField, _this.autosavingField) || other.autosavingField == _this.autosavingField));
}


@override
int get hashCode {
  final _this = this as BackpackFlashState;
  return Object.hash(runtimeType,_this.selectedKind,_this.selectedVendor,_this.selectedTarget,_this.targetAutoSelected,_this.selectedVersion,const DeepCollectionEquality().hash(_this.catalog),_this.status,_this.progress,_this.error,_this.pendingCheck,_this.bindPhraseError,_this.wifiSsidError,_this.wifiPasswordError,_this.autosavingField);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as BackpackFlashState;
  return 'BackpackFlashState(selectedKind: ${_this.selectedKind}, selectedVendor: ${_this.selectedVendor}, selectedTarget: ${_this.selectedTarget}, targetAutoSelected: ${_this.targetAutoSelected}, selectedVersion: ${_this.selectedVersion}, catalog: ${_this.catalog}, status: ${_this.status}, progress: ${_this.progress}, error: ${_this.error}, pendingCheck: ${_this.pendingCheck}, bindPhraseError: ${_this.bindPhraseError}, wifiSsidError: ${_this.wifiSsidError}, wifiPasswordError: ${_this.wifiPasswordError}, autosavingField: ${_this.autosavingField})';
}


}

/// @nodoc
abstract mixin class $BackpackFlashStateCopyWith<$Res>  {
  factory $BackpackFlashStateCopyWith(BackpackFlashState value, $Res Function(BackpackFlashState) _then) = _$BackpackFlashStateCopyWithImpl;
@useResult
$Res call({
 DeviceKind selectedKind, String? selectedVendor, BackpackTarget? selectedTarget, bool targetAutoSelected, String? selectedVersion, List<BackpackTarget> catalog, BackpackFlashStatus status, double progress, FlashError? error, BackpackPendingCheck? pendingCheck, FieldValidationError? bindPhraseError, FieldValidationError? wifiSsidError, FieldValidationError? wifiPasswordError, String? autosavingField
});


$BackpackTargetCopyWith<$Res>? get selectedTarget;

}
/// @nodoc
class _$BackpackFlashStateCopyWithImpl<$Res>
    implements $BackpackFlashStateCopyWith<$Res> {
  _$BackpackFlashStateCopyWithImpl(this._self, this._then);

  final BackpackFlashState _self;
  final $Res Function(BackpackFlashState) _then;

/// Create a copy of BackpackFlashState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedKind = null,Object? selectedVendor = freezed,Object? selectedTarget = freezed,Object? targetAutoSelected = null,Object? selectedVersion = freezed,Object? catalog = null,Object? status = null,Object? progress = null,Object? error = freezed,Object? pendingCheck = freezed,Object? bindPhraseError = freezed,Object? wifiSsidError = freezed,Object? wifiPasswordError = freezed,Object? autosavingField = freezed,}) {
  return _then(BackpackFlashState(
selectedKind: null == selectedKind ? _self.selectedKind : selectedKind // ignore: cast_nullable_to_non_nullable
as DeviceKind,selectedVendor: freezed == selectedVendor ? _self.selectedVendor : selectedVendor // ignore: cast_nullable_to_non_nullable
as String?,selectedTarget: freezed == selectedTarget ? _self.selectedTarget : selectedTarget // ignore: cast_nullable_to_non_nullable
as BackpackTarget?,targetAutoSelected: null == targetAutoSelected ? _self.targetAutoSelected : targetAutoSelected // ignore: cast_nullable_to_non_nullable
as bool,selectedVersion: freezed == selectedVersion ? _self.selectedVersion : selectedVersion // ignore: cast_nullable_to_non_nullable
as String?,catalog: null == catalog ? _self.catalog : catalog // ignore: cast_nullable_to_non_nullable
as List<BackpackTarget>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BackpackFlashStatus,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as FlashError?,pendingCheck: freezed == pendingCheck ? _self.pendingCheck : pendingCheck // ignore: cast_nullable_to_non_nullable
as BackpackPendingCheck?,bindPhraseError: freezed == bindPhraseError ? _self.bindPhraseError : bindPhraseError // ignore: cast_nullable_to_non_nullable
as FieldValidationError?,wifiSsidError: freezed == wifiSsidError ? _self.wifiSsidError : wifiSsidError // ignore: cast_nullable_to_non_nullable
as FieldValidationError?,wifiPasswordError: freezed == wifiPasswordError ? _self.wifiPasswordError : wifiPasswordError // ignore: cast_nullable_to_non_nullable
as FieldValidationError?,autosavingField: freezed == autosavingField ? _self.autosavingField : autosavingField // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of BackpackFlashState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackpackTargetCopyWith<$Res>? get selectedTarget {
    if (_self.selectedTarget == null) {
    return null;
  }

  return $BackpackTargetCopyWith<$Res>(_self.selectedTarget!, (value) {
    return _then(_self.copyWith(selectedTarget: value));
  });
}
}


/// Adds pattern-matching-related methods to [BackpackFlashState].
extension BackpackFlashStatePatterns on BackpackFlashState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackpackFlashState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackpackFlashState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackpackFlashState value)  $default,){
final _that = this;
switch (_that) {
case _BackpackFlashState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackpackFlashState value)?  $default,){
final _that = this;
switch (_that) {
case _BackpackFlashState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DeviceKind selectedKind,  String? selectedVendor,  BackpackTarget? selectedTarget,  bool targetAutoSelected,  String? selectedVersion,  List<BackpackTarget> catalog,  BackpackFlashStatus status,  double progress,  FlashError? error,  BackpackPendingCheck? pendingCheck,  FieldValidationError? bindPhraseError,  FieldValidationError? wifiSsidError,  FieldValidationError? wifiPasswordError,  String? autosavingField)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackpackFlashState() when $default != null:
return $default(_that.selectedKind,_that.selectedVendor,_that.selectedTarget,_that.targetAutoSelected,_that.selectedVersion,_that.catalog,_that.status,_that.progress,_that.error,_that.pendingCheck,_that.bindPhraseError,_that.wifiSsidError,_that.wifiPasswordError,_that.autosavingField);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DeviceKind selectedKind,  String? selectedVendor,  BackpackTarget? selectedTarget,  bool targetAutoSelected,  String? selectedVersion,  List<BackpackTarget> catalog,  BackpackFlashStatus status,  double progress,  FlashError? error,  BackpackPendingCheck? pendingCheck,  FieldValidationError? bindPhraseError,  FieldValidationError? wifiSsidError,  FieldValidationError? wifiPasswordError,  String? autosavingField)  $default,) {final _that = this;
switch (_that) {
case _BackpackFlashState():
return $default(_that.selectedKind,_that.selectedVendor,_that.selectedTarget,_that.targetAutoSelected,_that.selectedVersion,_that.catalog,_that.status,_that.progress,_that.error,_that.pendingCheck,_that.bindPhraseError,_that.wifiSsidError,_that.wifiPasswordError,_that.autosavingField);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DeviceKind selectedKind,  String? selectedVendor,  BackpackTarget? selectedTarget,  bool targetAutoSelected,  String? selectedVersion,  List<BackpackTarget> catalog,  BackpackFlashStatus status,  double progress,  FlashError? error,  BackpackPendingCheck? pendingCheck,  FieldValidationError? bindPhraseError,  FieldValidationError? wifiSsidError,  FieldValidationError? wifiPasswordError,  String? autosavingField)?  $default,) {final _that = this;
switch (_that) {
case _BackpackFlashState() when $default != null:
return $default(_that.selectedKind,_that.selectedVendor,_that.selectedTarget,_that.targetAutoSelected,_that.selectedVersion,_that.catalog,_that.status,_that.progress,_that.error,_that.pendingCheck,_that.bindPhraseError,_that.wifiSsidError,_that.wifiPasswordError,_that.autosavingField);case _:
  return null;

}
}

}

/// @nodoc


class _BackpackFlashState with DiagnosticableTreeMixin implements BackpackFlashState {
  const _BackpackFlashState({this.selectedKind = DeviceKind.txBackpack, this.selectedVendor, this.selectedTarget, this.targetAutoSelected = false, this.selectedVersion,  List<BackpackTarget> catalog = const [], this.status = BackpackFlashStatus.idle, this.progress = 0.0, this.error, this.pendingCheck, this.bindPhraseError, this.wifiSsidError, this.wifiPasswordError, this.autosavingField}): _catalog = catalog;
  

@override@JsonKey() final  DeviceKind selectedKind;
@override final  String? selectedVendor;
@override final  BackpackTarget? selectedTarget;
/// True while [selectedTarget] was filled in from the connected Backpack
/// rather than picked by the pilot. Only an auto-filled target is
/// replaced when a different Backpack connects.
@override@JsonKey() final  bool targetAutoSelected;
@override final  String? selectedVersion;
/// Every entry of the selected release's catalog, any kind.
 final  List<BackpackTarget> _catalog;
/// Every entry of the selected release's catalog, any kind.
@override@JsonKey() List<BackpackTarget> get catalog {
  if (_catalog is EqualUnmodifiableListView) return _catalog;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_catalog);
}

@override@JsonKey() final  BackpackFlashStatus status;
@override@JsonKey() final  double progress;
@override final  FlashError? error;
/// Set while [status] is `awaitingConfirmation`.
@override final  BackpackPendingCheck? pendingCheck;
@override final  FieldValidationError? bindPhraseError;
@override final  FieldValidationError? wifiSsidError;
@override final  FieldValidationError? wifiPasswordError;
@override final  String? autosavingField;

/// Create a copy of BackpackFlashState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackpackFlashStateCopyWith<_BackpackFlashState> get copyWith => __$BackpackFlashStateCopyWithImpl<_BackpackFlashState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'BackpackFlashState'))
    ..add(DiagnosticsProperty('selectedKind', selectedKind))..add(DiagnosticsProperty('selectedVendor', selectedVendor))..add(DiagnosticsProperty('selectedTarget', selectedTarget))..add(DiagnosticsProperty('targetAutoSelected', targetAutoSelected))..add(DiagnosticsProperty('selectedVersion', selectedVersion))..add(DiagnosticsProperty('catalog', catalog))..add(DiagnosticsProperty('status', status))..add(DiagnosticsProperty('progress', progress))..add(DiagnosticsProperty('error', error))..add(DiagnosticsProperty('pendingCheck', pendingCheck))..add(DiagnosticsProperty('bindPhraseError', bindPhraseError))..add(DiagnosticsProperty('wifiSsidError', wifiSsidError))..add(DiagnosticsProperty('wifiPasswordError', wifiPasswordError))..add(DiagnosticsProperty('autosavingField', autosavingField));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackpackFlashState&&(identical(other.selectedKind, selectedKind) || other.selectedKind == selectedKind)&&(identical(other.selectedVendor, selectedVendor) || other.selectedVendor == selectedVendor)&&(identical(other.selectedTarget, selectedTarget) || other.selectedTarget == selectedTarget)&&(identical(other.targetAutoSelected, targetAutoSelected) || other.targetAutoSelected == targetAutoSelected)&&(identical(other.selectedVersion, selectedVersion) || other.selectedVersion == selectedVersion)&&const DeepCollectionEquality().equals(other.catalog, _catalog)&&(identical(other.status, status) || other.status == status)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.error, error) || other.error == error)&&(identical(other.pendingCheck, pendingCheck) || other.pendingCheck == pendingCheck)&&(identical(other.bindPhraseError, bindPhraseError) || other.bindPhraseError == bindPhraseError)&&(identical(other.wifiSsidError, wifiSsidError) || other.wifiSsidError == wifiSsidError)&&(identical(other.wifiPasswordError, wifiPasswordError) || other.wifiPasswordError == wifiPasswordError)&&(identical(other.autosavingField, autosavingField) || other.autosavingField == autosavingField));
}


@override
int get hashCode {
    return Object.hash(runtimeType,selectedKind,selectedVendor,selectedTarget,targetAutoSelected,selectedVersion,const DeepCollectionEquality().hash(_catalog),status,progress,error,pendingCheck,bindPhraseError,wifiSsidError,wifiPasswordError,autosavingField);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'BackpackFlashState(selectedKind: $selectedKind, selectedVendor: $selectedVendor, selectedTarget: $selectedTarget, targetAutoSelected: $targetAutoSelected, selectedVersion: $selectedVersion, catalog: $catalog, status: $status, progress: $progress, error: $error, pendingCheck: $pendingCheck, bindPhraseError: $bindPhraseError, wifiSsidError: $wifiSsidError, wifiPasswordError: $wifiPasswordError, autosavingField: $autosavingField)';
}


}

/// @nodoc
abstract mixin class _$BackpackFlashStateCopyWith<$Res> implements $BackpackFlashStateCopyWith<$Res> {
  factory _$BackpackFlashStateCopyWith(_BackpackFlashState value, $Res Function(_BackpackFlashState) _then) = __$BackpackFlashStateCopyWithImpl;
@override @useResult
$Res call({
 DeviceKind selectedKind, String? selectedVendor, BackpackTarget? selectedTarget, bool targetAutoSelected, String? selectedVersion, List<BackpackTarget> catalog, BackpackFlashStatus status, double progress, FlashError? error, BackpackPendingCheck? pendingCheck, FieldValidationError? bindPhraseError, FieldValidationError? wifiSsidError, FieldValidationError? wifiPasswordError, String? autosavingField
});


@override $BackpackTargetCopyWith<$Res>? get selectedTarget;

}
/// @nodoc
class __$BackpackFlashStateCopyWithImpl<$Res>
    implements _$BackpackFlashStateCopyWith<$Res> {
  __$BackpackFlashStateCopyWithImpl(this._self, this._then);

  final _BackpackFlashState _self;
  final $Res Function(_BackpackFlashState) _then;

/// Create a copy of BackpackFlashState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedKind = null,Object? selectedVendor = freezed,Object? selectedTarget = freezed,Object? targetAutoSelected = null,Object? selectedVersion = freezed,Object? catalog = null,Object? status = null,Object? progress = null,Object? error = freezed,Object? pendingCheck = freezed,Object? bindPhraseError = freezed,Object? wifiSsidError = freezed,Object? wifiPasswordError = freezed,Object? autosavingField = freezed,}) {
  return _then(_BackpackFlashState(
selectedKind: null == selectedKind ? _self.selectedKind : selectedKind // ignore: cast_nullable_to_non_nullable
as DeviceKind,selectedVendor: freezed == selectedVendor ? _self.selectedVendor : selectedVendor // ignore: cast_nullable_to_non_nullable
as String?,selectedTarget: freezed == selectedTarget ? _self.selectedTarget : selectedTarget // ignore: cast_nullable_to_non_nullable
as BackpackTarget?,targetAutoSelected: null == targetAutoSelected ? _self.targetAutoSelected : targetAutoSelected // ignore: cast_nullable_to_non_nullable
as bool,selectedVersion: freezed == selectedVersion ? _self.selectedVersion : selectedVersion // ignore: cast_nullable_to_non_nullable
as String?,catalog: null == catalog ? _self._catalog : catalog // ignore: cast_nullable_to_non_nullable
as List<BackpackTarget>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BackpackFlashStatus,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as FlashError?,pendingCheck: freezed == pendingCheck ? _self.pendingCheck : pendingCheck // ignore: cast_nullable_to_non_nullable
as BackpackPendingCheck?,bindPhraseError: freezed == bindPhraseError ? _self.bindPhraseError : bindPhraseError // ignore: cast_nullable_to_non_nullable
as FieldValidationError?,wifiSsidError: freezed == wifiSsidError ? _self.wifiSsidError : wifiSsidError // ignore: cast_nullable_to_non_nullable
as FieldValidationError?,wifiPasswordError: freezed == wifiPasswordError ? _self.wifiPasswordError : wifiPasswordError // ignore: cast_nullable_to_non_nullable
as FieldValidationError?,autosavingField: freezed == autosavingField ? _self.autosavingField : autosavingField // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of BackpackFlashState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackpackTargetCopyWith<$Res>? get selectedTarget {
    if (_self.selectedTarget == null) {
    return null;
  }

  return $BackpackTargetCopyWith<$Res>(_self.selectedTarget!, (value) {
    return _then(_self.copyWith(selectedTarget: value));
  });
}
}

// dart format on
