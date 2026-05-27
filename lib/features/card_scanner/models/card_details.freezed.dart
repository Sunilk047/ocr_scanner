// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_details.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CardDetails _$CardDetailsFromJson(Map<String, dynamic> json) {
  return _CardDetails.fromJson(json);
}

/// @nodoc
mixin _$CardDetails {
  String get cardNumber => throw _privateConstructorUsedError;
  String? get holderName => throw _privateConstructorUsedError;
  String? get expiryDate => throw _privateConstructorUsedError;
  bool get isValid => throw _privateConstructorUsedError;
  String? get rawText => throw _privateConstructorUsedError;

  /// Serializes this CardDetails to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CardDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CardDetailsCopyWith<CardDetails> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CardDetailsCopyWith<$Res> {
  factory $CardDetailsCopyWith(CardDetails value, $Res Function(CardDetails) then) = _$CardDetailsCopyWithImpl<$Res, CardDetails>;
  @useResult
  $Res call({String cardNumber, String? holderName, String? expiryDate, bool isValid, String? rawText});
}

/// @nodoc
class _$CardDetailsCopyWithImpl<$Res, $Val extends CardDetails> implements $CardDetailsCopyWith<$Res> {
  _$CardDetailsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CardDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cardNumber = null,
    Object? holderName = freezed,
    Object? expiryDate = freezed,
    Object? isValid = null,
    Object? rawText = freezed,
  }) {
    return _then(
      _value.copyWith(
            cardNumber: null == cardNumber
                ? _value.cardNumber
                : cardNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            holderName: freezed == holderName
                ? _value.holderName
                : holderName // ignore: cast_nullable_to_non_nullable
                      as String?,
            expiryDate: freezed == expiryDate
                ? _value.expiryDate
                : expiryDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            isValid: null == isValid
                ? _value.isValid
                : isValid // ignore: cast_nullable_to_non_nullable
                      as bool,
            rawText: freezed == rawText
                ? _value.rawText
                : rawText // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CardDetailsImplCopyWith<$Res> implements $CardDetailsCopyWith<$Res> {
  factory _$$CardDetailsImplCopyWith(_$CardDetailsImpl value, $Res Function(_$CardDetailsImpl) then) = __$$CardDetailsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String cardNumber, String? holderName, String? expiryDate, bool isValid, String? rawText});
}

/// @nodoc
class __$$CardDetailsImplCopyWithImpl<$Res> extends _$CardDetailsCopyWithImpl<$Res, _$CardDetailsImpl> implements _$$CardDetailsImplCopyWith<$Res> {
  __$$CardDetailsImplCopyWithImpl(_$CardDetailsImpl _value, $Res Function(_$CardDetailsImpl) _then) : super(_value, _then);

  /// Create a copy of CardDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cardNumber = null,
    Object? holderName = freezed,
    Object? expiryDate = freezed,
    Object? isValid = null,
    Object? rawText = freezed,
  }) {
    return _then(
      _$CardDetailsImpl(
        cardNumber: null == cardNumber
            ? _value.cardNumber
            : cardNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        holderName: freezed == holderName
            ? _value.holderName
            : holderName // ignore: cast_nullable_to_non_nullable
                  as String?,
        expiryDate: freezed == expiryDate
            ? _value.expiryDate
            : expiryDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        isValid: null == isValid
            ? _value.isValid
            : isValid // ignore: cast_nullable_to_non_nullable
                  as bool,
        rawText: freezed == rawText
            ? _value.rawText
            : rawText // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CardDetailsImpl implements _CardDetails {
  const _$CardDetailsImpl({required this.cardNumber, this.holderName, this.expiryDate, required this.isValid, this.rawText});

  factory _$CardDetailsImpl.fromJson(Map<String, dynamic> json) => _$$CardDetailsImplFromJson(json);

  @override
  final String cardNumber;
  @override
  final String? holderName;
  @override
  final String? expiryDate;
  @override
  final bool isValid;
  @override
  final String? rawText;

  @override
  String toString() {
    return 'CardDetails(cardNumber: $cardNumber, holderName: $holderName, expiryDate: $expiryDate, isValid: $isValid, rawText: $rawText)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CardDetailsImpl &&
            (identical(other.cardNumber, cardNumber) || other.cardNumber == cardNumber) &&
            (identical(other.holderName, holderName) || other.holderName == holderName) &&
            (identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate) &&
            (identical(other.isValid, isValid) || other.isValid == isValid) &&
            (identical(other.rawText, rawText) || other.rawText == rawText));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, cardNumber, holderName, expiryDate, isValid, rawText);

  /// Create a copy of CardDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CardDetailsImplCopyWith<_$CardDetailsImpl> get copyWith => __$$CardDetailsImplCopyWithImpl<_$CardDetailsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CardDetailsImplToJson(this);
  }
}

abstract class _CardDetails implements CardDetails {
  const factory _CardDetails({
    required final String cardNumber,
    final String? holderName,
    final String? expiryDate,
    required final bool isValid,
    final String? rawText,
  }) = _$CardDetailsImpl;

  factory _CardDetails.fromJson(Map<String, dynamic> json) = _$CardDetailsImpl.fromJson;

  @override
  String get cardNumber;
  @override
  String? get holderName;
  @override
  String? get expiryDate;
  @override
  bool get isValid;
  @override
  String? get rawText;

  /// Create a copy of CardDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CardDetailsImplCopyWith<_$CardDetailsImpl> get copyWith => throw _privateConstructorUsedError;
}
