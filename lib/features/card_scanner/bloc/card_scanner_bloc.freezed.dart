// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_scanner_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$CardScannerEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() scanFromCamera,
    required TResult Function() scanFromGallery,
    required TResult Function() reset,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? scanFromCamera,
    TResult? Function()? scanFromGallery,
    TResult? Function()? reset,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? scanFromCamera,
    TResult Function()? scanFromGallery,
    TResult Function()? reset,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ScanFromCamera value) scanFromCamera,
    required TResult Function(_ScanFromGallery value) scanFromGallery,
    required TResult Function(_Reset value) reset,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ScanFromCamera value)? scanFromCamera,
    TResult? Function(_ScanFromGallery value)? scanFromGallery,
    TResult? Function(_Reset value)? reset,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ScanFromCamera value)? scanFromCamera,
    TResult Function(_ScanFromGallery value)? scanFromGallery,
    TResult Function(_Reset value)? reset,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CardScannerEventCopyWith<$Res> {
  factory $CardScannerEventCopyWith(CardScannerEvent value, $Res Function(CardScannerEvent) then) =
      _$CardScannerEventCopyWithImpl<$Res, CardScannerEvent>;
}

/// @nodoc
class _$CardScannerEventCopyWithImpl<$Res, $Val extends CardScannerEvent> implements $CardScannerEventCopyWith<$Res> {
  _$CardScannerEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CardScannerEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$ScanFromCameraImplCopyWith<$Res> {
  factory _$$ScanFromCameraImplCopyWith(_$ScanFromCameraImpl value, $Res Function(_$ScanFromCameraImpl) then) =
      __$$ScanFromCameraImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ScanFromCameraImplCopyWithImpl<$Res> extends _$CardScannerEventCopyWithImpl<$Res, _$ScanFromCameraImpl>
    implements _$$ScanFromCameraImplCopyWith<$Res> {
  __$$ScanFromCameraImplCopyWithImpl(_$ScanFromCameraImpl _value, $Res Function(_$ScanFromCameraImpl) _then) : super(_value, _then);

  /// Create a copy of CardScannerEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ScanFromCameraImpl implements _ScanFromCamera {
  const _$ScanFromCameraImpl();

  @override
  String toString() {
    return 'CardScannerEvent.scanFromCamera()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _$ScanFromCameraImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() scanFromCamera,
    required TResult Function() scanFromGallery,
    required TResult Function() reset,
  }) {
    return scanFromCamera();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? scanFromCamera,
    TResult? Function()? scanFromGallery,
    TResult? Function()? reset,
  }) {
    return scanFromCamera?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? scanFromCamera,
    TResult Function()? scanFromGallery,
    TResult Function()? reset,
    required TResult orElse(),
  }) {
    if (scanFromCamera != null) {
      return scanFromCamera();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ScanFromCamera value) scanFromCamera,
    required TResult Function(_ScanFromGallery value) scanFromGallery,
    required TResult Function(_Reset value) reset,
  }) {
    return scanFromCamera(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ScanFromCamera value)? scanFromCamera,
    TResult? Function(_ScanFromGallery value)? scanFromGallery,
    TResult? Function(_Reset value)? reset,
  }) {
    return scanFromCamera?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ScanFromCamera value)? scanFromCamera,
    TResult Function(_ScanFromGallery value)? scanFromGallery,
    TResult Function(_Reset value)? reset,
    required TResult orElse(),
  }) {
    if (scanFromCamera != null) {
      return scanFromCamera(this);
    }
    return orElse();
  }
}

abstract class _ScanFromCamera implements CardScannerEvent {
  const factory _ScanFromCamera() = _$ScanFromCameraImpl;
}

/// @nodoc
abstract class _$$ScanFromGalleryImplCopyWith<$Res> {
  factory _$$ScanFromGalleryImplCopyWith(_$ScanFromGalleryImpl value, $Res Function(_$ScanFromGalleryImpl) then) =
      __$$ScanFromGalleryImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ScanFromGalleryImplCopyWithImpl<$Res> extends _$CardScannerEventCopyWithImpl<$Res, _$ScanFromGalleryImpl>
    implements _$$ScanFromGalleryImplCopyWith<$Res> {
  __$$ScanFromGalleryImplCopyWithImpl(_$ScanFromGalleryImpl _value, $Res Function(_$ScanFromGalleryImpl) _then) : super(_value, _then);

  /// Create a copy of CardScannerEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ScanFromGalleryImpl implements _ScanFromGallery {
  const _$ScanFromGalleryImpl();

  @override
  String toString() {
    return 'CardScannerEvent.scanFromGallery()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _$ScanFromGalleryImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() scanFromCamera,
    required TResult Function() scanFromGallery,
    required TResult Function() reset,
  }) {
    return scanFromGallery();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? scanFromCamera,
    TResult? Function()? scanFromGallery,
    TResult? Function()? reset,
  }) {
    return scanFromGallery?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? scanFromCamera,
    TResult Function()? scanFromGallery,
    TResult Function()? reset,
    required TResult orElse(),
  }) {
    if (scanFromGallery != null) {
      return scanFromGallery();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ScanFromCamera value) scanFromCamera,
    required TResult Function(_ScanFromGallery value) scanFromGallery,
    required TResult Function(_Reset value) reset,
  }) {
    return scanFromGallery(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ScanFromCamera value)? scanFromCamera,
    TResult? Function(_ScanFromGallery value)? scanFromGallery,
    TResult? Function(_Reset value)? reset,
  }) {
    return scanFromGallery?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ScanFromCamera value)? scanFromCamera,
    TResult Function(_ScanFromGallery value)? scanFromGallery,
    TResult Function(_Reset value)? reset,
    required TResult orElse(),
  }) {
    if (scanFromGallery != null) {
      return scanFromGallery(this);
    }
    return orElse();
  }
}

abstract class _ScanFromGallery implements CardScannerEvent {
  const factory _ScanFromGallery() = _$ScanFromGalleryImpl;
}

/// @nodoc
abstract class _$$ResetImplCopyWith<$Res> {
  factory _$$ResetImplCopyWith(_$ResetImpl value, $Res Function(_$ResetImpl) then) = __$$ResetImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResetImplCopyWithImpl<$Res> extends _$CardScannerEventCopyWithImpl<$Res, _$ResetImpl> implements _$$ResetImplCopyWith<$Res> {
  __$$ResetImplCopyWithImpl(_$ResetImpl _value, $Res Function(_$ResetImpl) _then) : super(_value, _then);

  /// Create a copy of CardScannerEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ResetImpl implements _Reset {
  const _$ResetImpl();

  @override
  String toString() {
    return 'CardScannerEvent.reset()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _$ResetImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() scanFromCamera,
    required TResult Function() scanFromGallery,
    required TResult Function() reset,
  }) {
    return reset();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? scanFromCamera,
    TResult? Function()? scanFromGallery,
    TResult? Function()? reset,
  }) {
    return reset?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? scanFromCamera,
    TResult Function()? scanFromGallery,
    TResult Function()? reset,
    required TResult orElse(),
  }) {
    if (reset != null) {
      return reset();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ScanFromCamera value) scanFromCamera,
    required TResult Function(_ScanFromGallery value) scanFromGallery,
    required TResult Function(_Reset value) reset,
  }) {
    return reset(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ScanFromCamera value)? scanFromCamera,
    TResult? Function(_ScanFromGallery value)? scanFromGallery,
    TResult? Function(_Reset value)? reset,
  }) {
    return reset?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ScanFromCamera value)? scanFromCamera,
    TResult Function(_ScanFromGallery value)? scanFromGallery,
    TResult Function(_Reset value)? reset,
    required TResult orElse(),
  }) {
    if (reset != null) {
      return reset(this);
    }
    return orElse();
  }
}

abstract class _Reset implements CardScannerEvent {
  const factory _Reset() = _$ResetImpl;
}

/// @nodoc
mixin _$CardScannerState {
  CardScanStatus get status => throw _privateConstructorUsedError;
  CardDetails? get cardDetails => throw _privateConstructorUsedError;
  String get error => throw _privateConstructorUsedError;

  /// The actual image file selected by the user — used for preview
  File? get scannedImage => throw _privateConstructorUsedError;

  /// Create a copy of CardScannerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CardScannerStateCopyWith<CardScannerState> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CardScannerStateCopyWith<$Res> {
  factory $CardScannerStateCopyWith(CardScannerState value, $Res Function(CardScannerState) then) =
      _$CardScannerStateCopyWithImpl<$Res, CardScannerState>;
  @useResult
  $Res call({CardScanStatus status, CardDetails? cardDetails, String error, File? scannedImage});

  $CardDetailsCopyWith<$Res>? get cardDetails;
}

/// @nodoc
class _$CardScannerStateCopyWithImpl<$Res, $Val extends CardScannerState> implements $CardScannerStateCopyWith<$Res> {
  _$CardScannerStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CardScannerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? status = null, Object? cardDetails = freezed, Object? error = null, Object? scannedImage = freezed}) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as CardScanStatus,
            cardDetails: freezed == cardDetails
                ? _value.cardDetails
                : cardDetails // ignore: cast_nullable_to_non_nullable
                      as CardDetails?,
            error: null == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String,
            scannedImage: freezed == scannedImage
                ? _value.scannedImage
                : scannedImage // ignore: cast_nullable_to_non_nullable
                      as File?,
          )
          as $Val,
    );
  }

  /// Create a copy of CardScannerState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CardDetailsCopyWith<$Res>? get cardDetails {
    if (_value.cardDetails == null) {
      return null;
    }

    return $CardDetailsCopyWith<$Res>(_value.cardDetails!, (value) {
      return _then(_value.copyWith(cardDetails: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CardScannerStateImplCopyWith<$Res> implements $CardScannerStateCopyWith<$Res> {
  factory _$$CardScannerStateImplCopyWith(_$CardScannerStateImpl value, $Res Function(_$CardScannerStateImpl) then) =
      __$$CardScannerStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({CardScanStatus status, CardDetails? cardDetails, String error, File? scannedImage});

  @override
  $CardDetailsCopyWith<$Res>? get cardDetails;
}

/// @nodoc
class __$$CardScannerStateImplCopyWithImpl<$Res> extends _$CardScannerStateCopyWithImpl<$Res, _$CardScannerStateImpl>
    implements _$$CardScannerStateImplCopyWith<$Res> {
  __$$CardScannerStateImplCopyWithImpl(_$CardScannerStateImpl _value, $Res Function(_$CardScannerStateImpl) _then) : super(_value, _then);

  /// Create a copy of CardScannerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? status = null, Object? cardDetails = freezed, Object? error = null, Object? scannedImage = freezed}) {
    return _then(
      _$CardScannerStateImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as CardScanStatus,
        cardDetails: freezed == cardDetails
            ? _value.cardDetails
            : cardDetails // ignore: cast_nullable_to_non_nullable
                  as CardDetails?,
        error: null == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String,
        scannedImage: freezed == scannedImage
            ? _value.scannedImage
            : scannedImage // ignore: cast_nullable_to_non_nullable
                  as File?,
      ),
    );
  }
}

/// @nodoc

class _$CardScannerStateImpl implements _CardScannerState {
  const _$CardScannerStateImpl({this.status = CardScanStatus.initial, this.cardDetails, this.error = '', this.scannedImage});

  @override
  @JsonKey()
  final CardScanStatus status;
  @override
  final CardDetails? cardDetails;
  @override
  @JsonKey()
  final String error;

  /// The actual image file selected by the user — used for preview
  @override
  final File? scannedImage;

  @override
  String toString() {
    return 'CardScannerState(status: $status, cardDetails: $cardDetails, error: $error, scannedImage: $scannedImage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CardScannerStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.cardDetails, cardDetails) || other.cardDetails == cardDetails) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.scannedImage, scannedImage) || other.scannedImage == scannedImage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, cardDetails, error, scannedImage);

  /// Create a copy of CardScannerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CardScannerStateImplCopyWith<_$CardScannerStateImpl> get copyWith =>
      __$$CardScannerStateImplCopyWithImpl<_$CardScannerStateImpl>(this, _$identity);
}

abstract class _CardScannerState implements CardScannerState {
  const factory _CardScannerState({final CardScanStatus status, final CardDetails? cardDetails, final String error, final File? scannedImage}) =
      _$CardScannerStateImpl;

  @override
  CardScanStatus get status;
  @override
  CardDetails? get cardDetails;
  @override
  String get error;

  /// The actual image file selected by the user — used for preview
  @override
  File? get scannedImage;

  /// Create a copy of CardScannerState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CardScannerStateImplCopyWith<_$CardScannerStateImpl> get copyWith => throw _privateConstructorUsedError;
}
