// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flashing_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FlashingState implements DiagnosticableTreeMixin {

 String? get selectedDeviceType; String? get selectedVendor; String? get selectedFrequency; TargetDefinition? get selectedTarget;/// True while [selectedTarget] was filled in from the connected device
/// rather than picked by the pilot. Only an auto-filled target is
/// replaced when a different device connects.
 bool get targetAutoSelected; String? get selectedVersion; FlashingStatus get status; double get progress; FlashError? get error; String get bindPhrase; String get wifiSsid; String get wifiPassword; int get regulatoryDomain;/// A dual-band target's 2.4GHz region, set separately from its sub-GHz
/// domain ([regulatoryDomain]); see `regulatory_domain.dart`.
 int get region2400; int get wifiOnInterval; String? get autosavingField; FieldValidationError? get bindPhraseError; FieldValidationError? get wifiSsidError; FieldValidationError? get wifiPasswordError;/// Name of the local file being flashed (see
/// [FlashingController.flashLocalFirmware]); null for a catalog flash.
 String? get localFirmwareName;
/// Create a copy of FlashingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlashingStateCopyWith<FlashingState> get copyWith => _$FlashingStateCopyWithImpl<FlashingState>(this as FlashingState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as FlashingState;
  properties
    ..add(DiagnosticsProperty('type', 'FlashingState'))
    ..add(DiagnosticsProperty('selectedDeviceType', _this.selectedDeviceType))..add(DiagnosticsProperty('selectedVendor', _this.selectedVendor))..add(DiagnosticsProperty('selectedFrequency', _this.selectedFrequency))..add(DiagnosticsProperty('selectedTarget', _this.selectedTarget))..add(DiagnosticsProperty('targetAutoSelected', _this.targetAutoSelected))..add(DiagnosticsProperty('selectedVersion', _this.selectedVersion))..add(DiagnosticsProperty('status', _this.status))..add(DiagnosticsProperty('progress', _this.progress))..add(DiagnosticsProperty('error', _this.error))..add(DiagnosticsProperty('bindPhrase', _this.bindPhrase))..add(DiagnosticsProperty('wifiSsid', _this.wifiSsid))..add(DiagnosticsProperty('wifiPassword', _this.wifiPassword))..add(DiagnosticsProperty('regulatoryDomain', _this.regulatoryDomain))..add(DiagnosticsProperty('region2400', _this.region2400))..add(DiagnosticsProperty('wifiOnInterval', _this.wifiOnInterval))..add(DiagnosticsProperty('autosavingField', _this.autosavingField))..add(DiagnosticsProperty('bindPhraseError', _this.bindPhraseError))..add(DiagnosticsProperty('wifiSsidError', _this.wifiSsidError))..add(DiagnosticsProperty('wifiPasswordError', _this.wifiPasswordError))..add(DiagnosticsProperty('localFirmwareName', _this.localFirmwareName));
}

@override
bool operator ==(Object other) {
  final _this = this as FlashingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlashingState&&(identical(other.selectedDeviceType, _this.selectedDeviceType) || other.selectedDeviceType == _this.selectedDeviceType)&&(identical(other.selectedVendor, _this.selectedVendor) || other.selectedVendor == _this.selectedVendor)&&(identical(other.selectedFrequency, _this.selectedFrequency) || other.selectedFrequency == _this.selectedFrequency)&&(identical(other.selectedTarget, _this.selectedTarget) || other.selectedTarget == _this.selectedTarget)&&(identical(other.targetAutoSelected, _this.targetAutoSelected) || other.targetAutoSelected == _this.targetAutoSelected)&&(identical(other.selectedVersion, _this.selectedVersion) || other.selectedVersion == _this.selectedVersion)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.bindPhrase, _this.bindPhrase) || other.bindPhrase == _this.bindPhrase)&&(identical(other.wifiSsid, _this.wifiSsid) || other.wifiSsid == _this.wifiSsid)&&(identical(other.wifiPassword, _this.wifiPassword) || other.wifiPassword == _this.wifiPassword)&&(identical(other.regulatoryDomain, _this.regulatoryDomain) || other.regulatoryDomain == _this.regulatoryDomain)&&(identical(other.region2400, _this.region2400) || other.region2400 == _this.region2400)&&(identical(other.wifiOnInterval, _this.wifiOnInterval) || other.wifiOnInterval == _this.wifiOnInterval)&&(identical(other.autosavingField, _this.autosavingField) || other.autosavingField == _this.autosavingField)&&(identical(other.bindPhraseError, _this.bindPhraseError) || other.bindPhraseError == _this.bindPhraseError)&&(identical(other.wifiSsidError, _this.wifiSsidError) || other.wifiSsidError == _this.wifiSsidError)&&(identical(other.wifiPasswordError, _this.wifiPasswordError) || other.wifiPasswordError == _this.wifiPasswordError)&&(identical(other.localFirmwareName, _this.localFirmwareName) || other.localFirmwareName == _this.localFirmwareName));
}


@override
int get hashCode {
  final _this = this as FlashingState;
  return Object.hashAll([runtimeType,_this.selectedDeviceType,_this.selectedVendor,_this.selectedFrequency,_this.selectedTarget,_this.targetAutoSelected,_this.selectedVersion,_this.status,_this.progress,_this.error,_this.bindPhrase,_this.wifiSsid,_this.wifiPassword,_this.regulatoryDomain,_this.region2400,_this.wifiOnInterval,_this.autosavingField,_this.bindPhraseError,_this.wifiSsidError,_this.wifiPasswordError,_this.localFirmwareName]);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as FlashingState;
  return 'FlashingState(selectedDeviceType: ${_this.selectedDeviceType}, selectedVendor: ${_this.selectedVendor}, selectedFrequency: ${_this.selectedFrequency}, selectedTarget: ${_this.selectedTarget}, targetAutoSelected: ${_this.targetAutoSelected}, selectedVersion: ${_this.selectedVersion}, status: ${_this.status}, progress: ${_this.progress}, error: ${_this.error}, bindPhrase: ${_this.bindPhrase}, wifiSsid: ${_this.wifiSsid}, wifiPassword: ${_this.wifiPassword}, regulatoryDomain: ${_this.regulatoryDomain}, region2400: ${_this.region2400}, wifiOnInterval: ${_this.wifiOnInterval}, autosavingField: ${_this.autosavingField}, bindPhraseError: ${_this.bindPhraseError}, wifiSsidError: ${_this.wifiSsidError}, wifiPasswordError: ${_this.wifiPasswordError}, localFirmwareName: ${_this.localFirmwareName})';
}


}

/// @nodoc
abstract mixin class $FlashingStateCopyWith<$Res>  {
  factory $FlashingStateCopyWith(FlashingState value, $Res Function(FlashingState) _then) = _$FlashingStateCopyWithImpl;
@useResult
$Res call({
 String? selectedDeviceType, String? selectedVendor, String? selectedFrequency, TargetDefinition? selectedTarget, bool targetAutoSelected, String? selectedVersion, FlashingStatus status, double progress, FlashError? error, String bindPhrase, String wifiSsid, String wifiPassword, int regulatoryDomain, int region2400, int wifiOnInterval, String? autosavingField, FieldValidationError? bindPhraseError, FieldValidationError? wifiSsidError, FieldValidationError? wifiPasswordError, String? localFirmwareName
});


$TargetDefinitionCopyWith<$Res>? get selectedTarget;

}
/// @nodoc
class _$FlashingStateCopyWithImpl<$Res>
    implements $FlashingStateCopyWith<$Res> {
  _$FlashingStateCopyWithImpl(this._self, this._then);

  final FlashingState _self;
  final $Res Function(FlashingState) _then;

/// Create a copy of FlashingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedDeviceType = freezed,Object? selectedVendor = freezed,Object? selectedFrequency = freezed,Object? selectedTarget = freezed,Object? targetAutoSelected = null,Object? selectedVersion = freezed,Object? status = null,Object? progress = null,Object? error = freezed,Object? bindPhrase = null,Object? wifiSsid = null,Object? wifiPassword = null,Object? regulatoryDomain = null,Object? region2400 = null,Object? wifiOnInterval = null,Object? autosavingField = freezed,Object? bindPhraseError = freezed,Object? wifiSsidError = freezed,Object? wifiPasswordError = freezed,Object? localFirmwareName = freezed,}) {
  return _then(FlashingState(
selectedDeviceType: freezed == selectedDeviceType ? _self.selectedDeviceType : selectedDeviceType // ignore: cast_nullable_to_non_nullable
as String?,selectedVendor: freezed == selectedVendor ? _self.selectedVendor : selectedVendor // ignore: cast_nullable_to_non_nullable
as String?,selectedFrequency: freezed == selectedFrequency ? _self.selectedFrequency : selectedFrequency // ignore: cast_nullable_to_non_nullable
as String?,selectedTarget: freezed == selectedTarget ? _self.selectedTarget : selectedTarget // ignore: cast_nullable_to_non_nullable
as TargetDefinition?,targetAutoSelected: null == targetAutoSelected ? _self.targetAutoSelected : targetAutoSelected // ignore: cast_nullable_to_non_nullable
as bool,selectedVersion: freezed == selectedVersion ? _self.selectedVersion : selectedVersion // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FlashingStatus,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as FlashError?,bindPhrase: null == bindPhrase ? _self.bindPhrase : bindPhrase // ignore: cast_nullable_to_non_nullable
as String,wifiSsid: null == wifiSsid ? _self.wifiSsid : wifiSsid // ignore: cast_nullable_to_non_nullable
as String,wifiPassword: null == wifiPassword ? _self.wifiPassword : wifiPassword // ignore: cast_nullable_to_non_nullable
as String,regulatoryDomain: null == regulatoryDomain ? _self.regulatoryDomain : regulatoryDomain // ignore: cast_nullable_to_non_nullable
as int,region2400: null == region2400 ? _self.region2400 : region2400 // ignore: cast_nullable_to_non_nullable
as int,wifiOnInterval: null == wifiOnInterval ? _self.wifiOnInterval : wifiOnInterval // ignore: cast_nullable_to_non_nullable
as int,autosavingField: freezed == autosavingField ? _self.autosavingField : autosavingField // ignore: cast_nullable_to_non_nullable
as String?,bindPhraseError: freezed == bindPhraseError ? _self.bindPhraseError : bindPhraseError // ignore: cast_nullable_to_non_nullable
as FieldValidationError?,wifiSsidError: freezed == wifiSsidError ? _self.wifiSsidError : wifiSsidError // ignore: cast_nullable_to_non_nullable
as FieldValidationError?,wifiPasswordError: freezed == wifiPasswordError ? _self.wifiPasswordError : wifiPasswordError // ignore: cast_nullable_to_non_nullable
as FieldValidationError?,localFirmwareName: freezed == localFirmwareName ? _self.localFirmwareName : localFirmwareName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of FlashingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TargetDefinitionCopyWith<$Res>? get selectedTarget {
    if (_self.selectedTarget == null) {
    return null;
  }

  return $TargetDefinitionCopyWith<$Res>(_self.selectedTarget!, (value) {
    return _then(_self.copyWith(selectedTarget: value));
  });
}
}


/// Adds pattern-matching-related methods to [FlashingState].
extension FlashingStatePatterns on FlashingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlashingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlashingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlashingState value)  $default,){
final _that = this;
switch (_that) {
case _FlashingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlashingState value)?  $default,){
final _that = this;
switch (_that) {
case _FlashingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? selectedDeviceType,  String? selectedVendor,  String? selectedFrequency,  TargetDefinition? selectedTarget,  bool targetAutoSelected,  String? selectedVersion,  FlashingStatus status,  double progress,  FlashError? error,  String bindPhrase,  String wifiSsid,  String wifiPassword,  int regulatoryDomain,  int region2400,  int wifiOnInterval,  String? autosavingField,  FieldValidationError? bindPhraseError,  FieldValidationError? wifiSsidError,  FieldValidationError? wifiPasswordError,  String? localFirmwareName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlashingState() when $default != null:
return $default(_that.selectedDeviceType,_that.selectedVendor,_that.selectedFrequency,_that.selectedTarget,_that.targetAutoSelected,_that.selectedVersion,_that.status,_that.progress,_that.error,_that.bindPhrase,_that.wifiSsid,_that.wifiPassword,_that.regulatoryDomain,_that.region2400,_that.wifiOnInterval,_that.autosavingField,_that.bindPhraseError,_that.wifiSsidError,_that.wifiPasswordError,_that.localFirmwareName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? selectedDeviceType,  String? selectedVendor,  String? selectedFrequency,  TargetDefinition? selectedTarget,  bool targetAutoSelected,  String? selectedVersion,  FlashingStatus status,  double progress,  FlashError? error,  String bindPhrase,  String wifiSsid,  String wifiPassword,  int regulatoryDomain,  int region2400,  int wifiOnInterval,  String? autosavingField,  FieldValidationError? bindPhraseError,  FieldValidationError? wifiSsidError,  FieldValidationError? wifiPasswordError,  String? localFirmwareName)  $default,) {final _that = this;
switch (_that) {
case _FlashingState():
return $default(_that.selectedDeviceType,_that.selectedVendor,_that.selectedFrequency,_that.selectedTarget,_that.targetAutoSelected,_that.selectedVersion,_that.status,_that.progress,_that.error,_that.bindPhrase,_that.wifiSsid,_that.wifiPassword,_that.regulatoryDomain,_that.region2400,_that.wifiOnInterval,_that.autosavingField,_that.bindPhraseError,_that.wifiSsidError,_that.wifiPasswordError,_that.localFirmwareName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? selectedDeviceType,  String? selectedVendor,  String? selectedFrequency,  TargetDefinition? selectedTarget,  bool targetAutoSelected,  String? selectedVersion,  FlashingStatus status,  double progress,  FlashError? error,  String bindPhrase,  String wifiSsid,  String wifiPassword,  int regulatoryDomain,  int region2400,  int wifiOnInterval,  String? autosavingField,  FieldValidationError? bindPhraseError,  FieldValidationError? wifiSsidError,  FieldValidationError? wifiPasswordError,  String? localFirmwareName)?  $default,) {final _that = this;
switch (_that) {
case _FlashingState() when $default != null:
return $default(_that.selectedDeviceType,_that.selectedVendor,_that.selectedFrequency,_that.selectedTarget,_that.targetAutoSelected,_that.selectedVersion,_that.status,_that.progress,_that.error,_that.bindPhrase,_that.wifiSsid,_that.wifiPassword,_that.regulatoryDomain,_that.region2400,_that.wifiOnInterval,_that.autosavingField,_that.bindPhraseError,_that.wifiSsidError,_that.wifiPasswordError,_that.localFirmwareName);case _:
  return null;

}
}

}

/// @nodoc


class _FlashingState with DiagnosticableTreeMixin implements FlashingState {
  const _FlashingState({this.selectedDeviceType, this.selectedVendor, this.selectedFrequency, this.selectedTarget, this.targetAutoSelected = false, this.selectedVersion, this.status = FlashingStatus.idle, this.progress = 0.0, this.error, this.bindPhrase = '', this.wifiSsid = '', this.wifiPassword = '', this.regulatoryDomain = 0, this.region2400 = 0, this.wifiOnInterval = 60, this.autosavingField, this.bindPhraseError, this.wifiSsidError, this.wifiPasswordError, this.localFirmwareName});
  

@override final  String? selectedDeviceType;
@override final  String? selectedVendor;
@override final  String? selectedFrequency;
@override final  TargetDefinition? selectedTarget;
/// True while [selectedTarget] was filled in from the connected device
/// rather than picked by the pilot. Only an auto-filled target is
/// replaced when a different device connects.
@override@JsonKey() final  bool targetAutoSelected;
@override final  String? selectedVersion;
@override@JsonKey() final  FlashingStatus status;
@override@JsonKey() final  double progress;
@override final  FlashError? error;
@override@JsonKey() final  String bindPhrase;
@override@JsonKey() final  String wifiSsid;
@override@JsonKey() final  String wifiPassword;
@override@JsonKey() final  int regulatoryDomain;
/// A dual-band target's 2.4GHz region, set separately from its sub-GHz
/// domain ([regulatoryDomain]); see `regulatory_domain.dart`.
@override@JsonKey() final  int region2400;
@override@JsonKey() final  int wifiOnInterval;
@override final  String? autosavingField;
@override final  FieldValidationError? bindPhraseError;
@override final  FieldValidationError? wifiSsidError;
@override final  FieldValidationError? wifiPasswordError;
/// Name of the local file being flashed (see
/// [FlashingController.flashLocalFirmware]); null for a catalog flash.
@override final  String? localFirmwareName;

/// Create a copy of FlashingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlashingStateCopyWith<_FlashingState> get copyWith => __$FlashingStateCopyWithImpl<_FlashingState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'FlashingState'))
    ..add(DiagnosticsProperty('selectedDeviceType', selectedDeviceType))..add(DiagnosticsProperty('selectedVendor', selectedVendor))..add(DiagnosticsProperty('selectedFrequency', selectedFrequency))..add(DiagnosticsProperty('selectedTarget', selectedTarget))..add(DiagnosticsProperty('targetAutoSelected', targetAutoSelected))..add(DiagnosticsProperty('selectedVersion', selectedVersion))..add(DiagnosticsProperty('status', status))..add(DiagnosticsProperty('progress', progress))..add(DiagnosticsProperty('error', error))..add(DiagnosticsProperty('bindPhrase', bindPhrase))..add(DiagnosticsProperty('wifiSsid', wifiSsid))..add(DiagnosticsProperty('wifiPassword', wifiPassword))..add(DiagnosticsProperty('regulatoryDomain', regulatoryDomain))..add(DiagnosticsProperty('region2400', region2400))..add(DiagnosticsProperty('wifiOnInterval', wifiOnInterval))..add(DiagnosticsProperty('autosavingField', autosavingField))..add(DiagnosticsProperty('bindPhraseError', bindPhraseError))..add(DiagnosticsProperty('wifiSsidError', wifiSsidError))..add(DiagnosticsProperty('wifiPasswordError', wifiPasswordError))..add(DiagnosticsProperty('localFirmwareName', localFirmwareName));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlashingState&&(identical(other.selectedDeviceType, selectedDeviceType) || other.selectedDeviceType == selectedDeviceType)&&(identical(other.selectedVendor, selectedVendor) || other.selectedVendor == selectedVendor)&&(identical(other.selectedFrequency, selectedFrequency) || other.selectedFrequency == selectedFrequency)&&(identical(other.selectedTarget, selectedTarget) || other.selectedTarget == selectedTarget)&&(identical(other.targetAutoSelected, targetAutoSelected) || other.targetAutoSelected == targetAutoSelected)&&(identical(other.selectedVersion, selectedVersion) || other.selectedVersion == selectedVersion)&&(identical(other.status, status) || other.status == status)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.error, error) || other.error == error)&&(identical(other.bindPhrase, bindPhrase) || other.bindPhrase == bindPhrase)&&(identical(other.wifiSsid, wifiSsid) || other.wifiSsid == wifiSsid)&&(identical(other.wifiPassword, wifiPassword) || other.wifiPassword == wifiPassword)&&(identical(other.regulatoryDomain, regulatoryDomain) || other.regulatoryDomain == regulatoryDomain)&&(identical(other.region2400, region2400) || other.region2400 == region2400)&&(identical(other.wifiOnInterval, wifiOnInterval) || other.wifiOnInterval == wifiOnInterval)&&(identical(other.autosavingField, autosavingField) || other.autosavingField == autosavingField)&&(identical(other.bindPhraseError, bindPhraseError) || other.bindPhraseError == bindPhraseError)&&(identical(other.wifiSsidError, wifiSsidError) || other.wifiSsidError == wifiSsidError)&&(identical(other.wifiPasswordError, wifiPasswordError) || other.wifiPasswordError == wifiPasswordError)&&(identical(other.localFirmwareName, localFirmwareName) || other.localFirmwareName == localFirmwareName));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,selectedDeviceType,selectedVendor,selectedFrequency,selectedTarget,targetAutoSelected,selectedVersion,status,progress,error,bindPhrase,wifiSsid,wifiPassword,regulatoryDomain,region2400,wifiOnInterval,autosavingField,bindPhraseError,wifiSsidError,wifiPasswordError,localFirmwareName]);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'FlashingState(selectedDeviceType: $selectedDeviceType, selectedVendor: $selectedVendor, selectedFrequency: $selectedFrequency, selectedTarget: $selectedTarget, targetAutoSelected: $targetAutoSelected, selectedVersion: $selectedVersion, status: $status, progress: $progress, error: $error, bindPhrase: $bindPhrase, wifiSsid: $wifiSsid, wifiPassword: $wifiPassword, regulatoryDomain: $regulatoryDomain, region2400: $region2400, wifiOnInterval: $wifiOnInterval, autosavingField: $autosavingField, bindPhraseError: $bindPhraseError, wifiSsidError: $wifiSsidError, wifiPasswordError: $wifiPasswordError, localFirmwareName: $localFirmwareName)';
}


}

/// @nodoc
abstract mixin class _$FlashingStateCopyWith<$Res> implements $FlashingStateCopyWith<$Res> {
  factory _$FlashingStateCopyWith(_FlashingState value, $Res Function(_FlashingState) _then) = __$FlashingStateCopyWithImpl;
@override @useResult
$Res call({
 String? selectedDeviceType, String? selectedVendor, String? selectedFrequency, TargetDefinition? selectedTarget, bool targetAutoSelected, String? selectedVersion, FlashingStatus status, double progress, FlashError? error, String bindPhrase, String wifiSsid, String wifiPassword, int regulatoryDomain, int region2400, int wifiOnInterval, String? autosavingField, FieldValidationError? bindPhraseError, FieldValidationError? wifiSsidError, FieldValidationError? wifiPasswordError, String? localFirmwareName
});


@override $TargetDefinitionCopyWith<$Res>? get selectedTarget;

}
/// @nodoc
class __$FlashingStateCopyWithImpl<$Res>
    implements _$FlashingStateCopyWith<$Res> {
  __$FlashingStateCopyWithImpl(this._self, this._then);

  final _FlashingState _self;
  final $Res Function(_FlashingState) _then;

/// Create a copy of FlashingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedDeviceType = freezed,Object? selectedVendor = freezed,Object? selectedFrequency = freezed,Object? selectedTarget = freezed,Object? targetAutoSelected = null,Object? selectedVersion = freezed,Object? status = null,Object? progress = null,Object? error = freezed,Object? bindPhrase = null,Object? wifiSsid = null,Object? wifiPassword = null,Object? regulatoryDomain = null,Object? region2400 = null,Object? wifiOnInterval = null,Object? autosavingField = freezed,Object? bindPhraseError = freezed,Object? wifiSsidError = freezed,Object? wifiPasswordError = freezed,Object? localFirmwareName = freezed,}) {
  return _then(_FlashingState(
selectedDeviceType: freezed == selectedDeviceType ? _self.selectedDeviceType : selectedDeviceType // ignore: cast_nullable_to_non_nullable
as String?,selectedVendor: freezed == selectedVendor ? _self.selectedVendor : selectedVendor // ignore: cast_nullable_to_non_nullable
as String?,selectedFrequency: freezed == selectedFrequency ? _self.selectedFrequency : selectedFrequency // ignore: cast_nullable_to_non_nullable
as String?,selectedTarget: freezed == selectedTarget ? _self.selectedTarget : selectedTarget // ignore: cast_nullable_to_non_nullable
as TargetDefinition?,targetAutoSelected: null == targetAutoSelected ? _self.targetAutoSelected : targetAutoSelected // ignore: cast_nullable_to_non_nullable
as bool,selectedVersion: freezed == selectedVersion ? _self.selectedVersion : selectedVersion // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FlashingStatus,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as FlashError?,bindPhrase: null == bindPhrase ? _self.bindPhrase : bindPhrase // ignore: cast_nullable_to_non_nullable
as String,wifiSsid: null == wifiSsid ? _self.wifiSsid : wifiSsid // ignore: cast_nullable_to_non_nullable
as String,wifiPassword: null == wifiPassword ? _self.wifiPassword : wifiPassword // ignore: cast_nullable_to_non_nullable
as String,regulatoryDomain: null == regulatoryDomain ? _self.regulatoryDomain : regulatoryDomain // ignore: cast_nullable_to_non_nullable
as int,region2400: null == region2400 ? _self.region2400 : region2400 // ignore: cast_nullable_to_non_nullable
as int,wifiOnInterval: null == wifiOnInterval ? _self.wifiOnInterval : wifiOnInterval // ignore: cast_nullable_to_non_nullable
as int,autosavingField: freezed == autosavingField ? _self.autosavingField : autosavingField // ignore: cast_nullable_to_non_nullable
as String?,bindPhraseError: freezed == bindPhraseError ? _self.bindPhraseError : bindPhraseError // ignore: cast_nullable_to_non_nullable
as FieldValidationError?,wifiSsidError: freezed == wifiSsidError ? _self.wifiSsidError : wifiSsidError // ignore: cast_nullable_to_non_nullable
as FieldValidationError?,wifiPasswordError: freezed == wifiPasswordError ? _self.wifiPasswordError : wifiPasswordError // ignore: cast_nullable_to_non_nullable
as FieldValidationError?,localFirmwareName: freezed == localFirmwareName ? _self.localFirmwareName : localFirmwareName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of FlashingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TargetDefinitionCopyWith<$Res>? get selectedTarget {
    if (_self.selectedTarget == null) {
    return null;
  }

  return $TargetDefinitionCopyWith<$Res>(_self.selectedTarget!, (value) {
    return _then(_self.copyWith(selectedTarget: value));
  });
}
}

// dart format on
