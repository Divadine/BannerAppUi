import 'package:flutter_riverpod/flutter_riverpod.dart';

final imageSelectedProvider =
NotifierProvider<ImageSelectedNotifier, bool>(ImageSelectedNotifier.new);

class ImageSelectedNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void select(bool v) => state = v;
}