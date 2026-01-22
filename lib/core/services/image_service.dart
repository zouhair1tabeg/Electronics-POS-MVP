import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import '../utils/image_compressor.dart';

class ImageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final ImagePicker _picker = ImagePicker();

  Future<File?> pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      return File(pickedFile.path);
    }
    return null;
  }

  Future<String> uploadImage(File imageFile, String folder) async {
    // 1. Compress
    final compressedFile = await ImageCompressor.compressImage(imageFile);
    final fileToUpload = compressedFile ?? imageFile;

    // 2. Create Reference
    final fileName = '${DateTime.now().millisecondsSinceEpoch}${p.extension(imageFile.path)}';
    final ref = _storage.ref().child('$folder/$fileName');

    // 3. Upload
    await ref.putFile(fileToUpload);

    // 4. Get URL
    return await ref.getDownloadURL();
  }
}
