import 'package:freezed_annotation/freezed_annotation.dart';

part 'card_details.freezed.dart';
part 'card_details.g.dart';

@freezed
class CardDetails with _$CardDetails {
  const factory CardDetails({required String cardNumber, String? holderName, String? expiryDate, required bool isValid, String? rawText}) =
      _CardDetails;

  factory CardDetails.fromJson(Map<String, dynamic> json) => _$CardDetailsFromJson(json);
}
