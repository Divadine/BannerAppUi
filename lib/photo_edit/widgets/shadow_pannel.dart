import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:banner_app/photo_edit/utils/color_swatches.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class ShadowPanel extends ConsumerWidget {
  const ShadowPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final id = ref.watch(selectedTextProvider);
    if (id == null) return const SizedBox.shrink();
    final text = ref.watch(textProvider).firstWhere((t) => t.id == id);

    return ColorSwatchRow(
      selected: text.shadowColor,
      onChanged: (c) => ref.read(textProvider.notifier).setShadowColor(id, c),
    );
  }
}

