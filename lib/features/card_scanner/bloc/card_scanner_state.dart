part of 'card_scanner_bloc.dart';

enum CardScanStatus { initial, loading, success, error }

@freezed
class CardScannerState with _$CardScannerState {
  const factory CardScannerState({
    @Default(CardScanStatus.initial) CardScanStatus status,
    CardDetails? cardDetails,
    @Default('') String error,

    /// The actual image file selected by the user — used for preview
    File? scannedImage,
  }) = _CardScannerState;
}
