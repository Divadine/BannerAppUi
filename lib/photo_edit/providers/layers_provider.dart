import 'package:banner_app/photo_edit/providers/add_image_provider.dart';
import 'package:banner_app/photo_edit/providers/qr_provider.dart';
import 'package:banner_app/photo_edit/providers/shape_provider.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final layersOpenProvider = StateProvider<bool>((ref) => false);
final hiddenLayersProvider = StateProvider<Set<String>>((ref) => {});
final lockedLayersProvider = StateProvider<Set<String>>((ref) => {});

/// ids, bottom -> top
final layerOrderProvider = StateProvider<List<String>>((ref) => []);

void toggleId(WidgetRef ref, StateProvider<Set<String>> p, String id) {
  final s = {...ref.read(p)};
  s.contains(id) ? s.remove(id) : s.add(id);
  ref.read(p.notifier).state = s;
}

int _cmp(String a, String b) {
  final x = int.tryParse(a), y = int.tryParse(b);
  if (x != null && y != null) return x.compareTo(y);
  return a.compareTo(b);
}

/// Saved order + pudhu layers (kadaisi = top). Delete aana ids remove aagum.
List<String> mergedOrder(WidgetRef ref) {
  final all = <String>{
    ...ref.watch(qrProvider).map((e) => e.id),
    ...ref.watch(addImageProvider).map((e) => e.id),
    ...ref.watch(shapeProvider).map((e) => e.id),
    ...ref.watch(textProvider).map((e) => e.id),
  };
  final saved = ref.watch(layerOrderProvider);
  final kept = saved.where(all.contains).toList();
  final fresh = all.where((id) => !saved.contains(id)).toList()..sort(_cmp);
  return [...kept, ...fresh];
}