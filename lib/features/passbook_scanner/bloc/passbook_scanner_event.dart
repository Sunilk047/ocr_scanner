part of 'passbook_scanner_bloc.dart';

@freezed
class PassbookScannerEvent with _$PassbookScannerEvent {
  const factory PassbookScannerEvent.scanFromCamera() = _ScanFromCamera;
  const factory PassbookScannerEvent.scanFromGallery() = _ScanFromGallery;
  const factory PassbookScannerEvent.reset() = _Reset;
}
