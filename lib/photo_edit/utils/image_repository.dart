import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:typed_data';
class ImageRepository {
  final picker = ImagePicker();

  Future<File?> pickImageFromGallery() async{
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image == null) return null;

    return File(image.path);
  }


  Future<XFile?> pickImageFromCamera() async {

   final cameraImage = await  picker.pickImage(source: ImageSource.camera);
   return cameraImage;
  }

  Future<String?> saveImage(Uint8List bytes) async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/image_${DateTime.now().millisecondsSinceEpoch}.png');
    await file.writeAsBytes(bytes);
    return file.path;
  }

  
}