import 'dart:io';

import 'package:banner_app/photo_edit/utils/image_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final imagePickProvider = Provider((ref) => ImageRepository());


final imagProvider = NotifierProvider<ImageProvider,File?>(ImageProvider.new);



class ImageProvider  extends Notifier<File?>{
  late final ImageRepository imageRepository;

  File? build() {
    return null;
  }

  Future<void> uploadImage() async {

    try {
      final repo = ref.read(imagePickProvider);
      final  image = await repo.pickImageFromGallery();

      if(image != null){
        state = File(image.path);
      }
    }catch(e){
      state = null;
    }

  }

  void clearImage(){
    state = null;
  }

  void setImage(File file) => state = file;



}