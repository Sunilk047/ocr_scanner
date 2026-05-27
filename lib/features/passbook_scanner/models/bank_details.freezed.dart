// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bank_details.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

BankDetails _$BankDetailsFromJson(Map<String, dynamic> json) {
  return _BankDetails.fromJson(json);
}

/// @nodoc
mixin _$BankDetails {
  String? get accountHolderName => throw _privateConstructorUsedError;
  String? get accountNumber => throw _privateConstructorUsedError;
  String? get ifscCode => throw _privateConstructorUsedError;
  String? get rawText => throw _privateConstructorUsedError;

  /// Serializes this BankDetails to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BankDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BankDetailsCopyWith<BankDetails> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BankDetailsCopyWith<$Res> {
  factory $BankDetailsCopyWith(BankDetails value, $Res Function(BankDetails) then) = _$BankDetailsCopyWithImpl<$Res, BankDetails>;
  @useResult
  $Res call({String? accountHolderName, String? accountNumber, String? ifscCode, String? rawText});
}

/// @nodoc
class _$BankDetailsCopyWithImpl<$Res, $Val extends BankDetails> implements $BankDetailsCopyWith<$Res> {
  _$BankDetailsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BankDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? accountHolderName = freezed, Object? accountNumber = freezed, Object? ifscCode = freezed, Object? rawText = freezed}) {
    return _then(
      _value.copyWith(
            accountHolderName: freezed == accountHolderName
                ? _value.accountHolderName
                : accountHolderName // ignore: cast_nullable_to_non_nullable
                      as String?,
            accountNumber: freezed == accountNumber
                ? _value.accountNumber
                : accountNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            ifscCode: freezed == ifscCode
                ? _value.ifscCode
                : ifscCode // ignore: cast_nullable_to_non_nullable
                      as String?,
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
abstract class _$$BankDetailsImplCopyWith<$Res> implements $BankDetailsCopyWith<$Res> {
  factory _$$BankDetailsImplCopyWith(_$BankDetailsImpl value, $Res Function(_$BankDetailsImpl) then) = __$$BankDetailsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? accountHolderName, String? accountNumber, String? ifscCode, String? rawText});
}

/// @nodoc
class __$$BankDetailsImplCopyWithImpl<$Res> extends _$BankDetailsCopyWithImpl<$Res, _$BankDetailsImpl> implements _$$BankDetailsImplCopyWith<$Res> {
  __$$BankDetailsImplCopyWithImpl(_$BankDetailsImpl _value, $Res Function(_$BankDetailsImpl) _then) : super(_value, _then);

  /// Create a copy of BankDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? accountHolderName = freezed, Object? accountNumber = freezed, Object? ifscCode = freezed, Object? rawText = freezed}) {
    return _then(
      _$BankDetailsImpl(
        accountHolderName: freezed == accountHolderName
            ? _value.accountHolderName
            : accountHolderName // ignore: cast_nullable_to_non_nullable
                  as String?,
        accountNumber: freezed == accountNumber
            ? _value.accountNumber
            : accountNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        ifscCode: freezed == ifscCode
            ? _value.ifscCode
            : ifscCode // ignore: cast_nullable_to_non_nullable
                  as String?,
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
class _$BankDetailsImpl implements _BankDetails {
  const _$BankDetailsImpl({this.accountHolderName, this.accountNumber, this.ifscCode, this.rawText});

  factory _$BankDetailsImpl.fromJson(Map<String, dynamic> json) => _$$BankDetailsImplFromJson(json);

  @override
  final String? accountHolderName;
  @override
  final String? accountNumber;
  @override
  final String? ifscCode;
  @override
  final String? rawText;

  @override
  String toString() {
    return 'BankDetails(accountHolderName: $accountHolderName, accountNumber: $accountNumber, ifscCode: $ifscCode, rawText: $rawText)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BankDetailsImpl &&
            (identical(other.accountHolderName, accountHolderName) || other.accountHolderName == accountHolderName) &&
            (identical(other.accountNumber, accountNumber) || other.accountNumber == accountNumber) &&
            (identical(other.ifscCode, ifscCode) || other.ifscCode == ifscCode) &&
            (identical(other.rawText, rawText) || other.rawText == rawText));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountHolderName, accountNumber, ifscCode, rawText);

  /// Create a copy of BankDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BankDetailsImplCopyWith<_$BankDetailsImpl> get copyWith => __$$BankDetailsImplCopyWithImpl<_$BankDetailsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BankDetailsImplToJson(this);
  }
}

abstract class _BankDetails implements BankDetails {
  const factory _BankDetails({final String? accountHolderName, final String? accountNumber, final String? ifscCode, final String? rawText}) =
      _$BankDetailsImpl;

  factory _BankDetails.fromJson(Map<String, dynamic> json) = _$BankDetailsImpl.fromJson;

  @override
  String? get accountHolderName;
  @override
  String? get accountNumber;
  @override
  String? get ifscCode;
  @override
  String? get rawText;

  /// Create a copy of BankDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BankDetailsImplCopyWith<_$BankDetailsImpl> get copyWith => throw _privateConstructorUsedError;
}
