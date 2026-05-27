// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BankDetailsImpl _$$BankDetailsImplFromJson(Map<String, dynamic> json) => _$BankDetailsImpl(
  accountHolderName: json['accountHolderName'] as String?,
  accountNumber: json['accountNumber'] as String?,
  ifscCode: json['ifscCode'] as String?,
  rawText: json['rawText'] as String?,
);

Map<String, dynamic> _$$BankDetailsImplToJson(_$BankDetailsImpl instance) => <String, dynamic>{
  'accountHolderName': instance.accountHolderName,
  'accountNumber': instance.accountNumber,
  'ifscCode': instance.ifscCode,
  'rawText': instance.rawText,
};
