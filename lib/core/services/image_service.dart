import 'dart:io';
import 'package:image_picker/image_picker.dart';

/// Rasm tanlash servisi
class ImageService {
  final ImagePicker _picker = ImagePicker();

  /// Kameradan rasm olish
  Future<File?> pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        return File(image.path);
      }
      return null;
    } catch (e) {
      print('Kameradan rasm olishda xatolik: $e');
      return null;
    }
  }

  /// Galereyadan rasm tanlash
  Future<File?> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        return File(image.path);
      }
      return null;
    } catch (e) {
      print('Galereyadan rasm tanlashda xatolik: $e');
      return null;
    }
  }

  /// Ko'p rasmlarni tanlash
  Future<List<File>> pickMultipleImages() async {
    try {
      final List<XFile> images = await _picker.pickMultiImage(
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      return images.map((image) => File(image.path)).toList();
    } catch (e) {
      print('Rasmlarni tanlashda xatolik: $e');
      return [];
    }
  }
}
