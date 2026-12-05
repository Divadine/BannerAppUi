import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomPhotoNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void set(String path) => state = path;
  void clear() => state = null;
}

final customPhotoProvider =
NotifierProvider<CustomPhotoNotifier, String?>(CustomPhotoNotifier.new);