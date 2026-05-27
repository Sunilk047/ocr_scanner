part of 'passbook_scanner_bloc.dart';

enum PassbookScanStatus { initial, loading, success, error }

@freezed
class PassbookScannerState with _$PassbookScannerState {
  const factory PassbookScannerState({
    @Default(PassbookScanStatus.initial) PassbookScanStatus status,
    BankDetails? bankDetails,
    @Default('') String error,
    File? scannedImage,
  }) = _PassbookScannerState;
}
