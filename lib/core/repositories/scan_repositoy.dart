import 'dart:io';
import '../services/image_source_service.dart';
import 'ocr_repository.dart';

/// Ties together image picking and OCR.
/// Returns both the [File] and the extracted [String] so callers can show previews.
class ScanRepository {
  final OcrRepository _ocrRepository;
  final ImageSourceService _imageSourceService;

  ScanRepository({required OcrRepository ocrRepository, required ImageSourceService imageSourceService})
    : _ocrRepository = ocrRepository,
      _imageSourceService = imageSourceService;

  /// Returns null if user cancelled.
  Future<({File file, String text})?> scanFromGallery() async {
    final file = await _imageSourceService.pickFromGallery();
    if (file == null) return null;
    final text = await _ocrRepository.extractText(file);
    return (file: file, text: text);
  }

  /// Returns null if user cancelled.
  Future<({File file, String text})?> scanFromCamera() async {
    final file = await _imageSourceService.captureFromCamera();
    if (file == null) return null;
    final text = await _ocrRepository.extractText(file);
    return (file: file, text: text);
  }
}
