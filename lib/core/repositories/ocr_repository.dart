import 'dart:io';
import '../services/mlkit_text_recognition_service.dart';

class OcrRepository {
  final MlKitTextRecognitionService _service;

  OcrRepository({MlKitTextRecognitionService? service}) : _service = service ?? MlKitTextRecognitionService();

  Future<String> extractText(File imageFile) => _service.recognizeText(imageFile);

  Future<void> dispose() => _service.dispose();
}
