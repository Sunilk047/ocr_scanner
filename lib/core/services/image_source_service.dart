import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ImageSourceService {
  final ImagePicker _picker;

  ImageSourceService({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  Future<File?> pickFromGallery() async {
    final xFile = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 90);
    return xFile == null ? null : File(xFile.path);
  }

  Future<File?> captureFromCamera() async {
    final xFile = await _picker.pickImage(source: ImageSource.camera, imageQuality: 90, preferredCameraDevice: CameraDevice.rear);
    return xFile == null ? null : File(xFile.path);
  }
}
