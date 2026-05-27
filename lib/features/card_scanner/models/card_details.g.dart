// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CardDetailsImpl _$$CardDetailsImplFromJson(Map<String, dynamic> json) => _$CardDetailsImpl(
  cardNumber: json['cardNumber'] as String,
  holderName: json['holderName'] as String?,
  expiryDate: json['expiryDate'] as String?,
  isValid: json['isValid'] as bool,
  rawText: json['rawText'] as String?,
);

Map<String, dynamic> _$$CardDetailsImplToJson(_$CardDetailsImpl instance) => <String, dynamic>{
  'cardNumber': instance.cardNumber,
  'holderName': instance.holderName,
  'expiryDate': instance.expiryDate,
  'isValid': instance.isValid,
  'rawText': instance.rawText,
};
