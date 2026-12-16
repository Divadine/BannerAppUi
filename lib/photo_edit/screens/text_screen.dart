// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:photo_editing/providers/image_provider.dart';
// import 'package:photo_editing/providers/text_provider.dart';
// import 'package:photo_editing/screens/text_layer_view.dart';
//
// class TextScreen extends ConsumerStatefulWidget {
//   const TextScreen({super.key});
//
//   @override
//   ConsumerState<TextScreen> createState() => _TextScreenState();
// }
//
// class _TextScreenState extends ConsumerState<TextScreen> {
//
//
//   @override
//   Widget build(BuildContext context) {
//     final File? image = ref.watch(imagProvider);
//
//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               child: Center(
//                 child: image == null
//                     ? ElevatedButton(
//                   onPressed: () =>
//                       ref.read(imagProvider.notifier).uploadImage(),
//                   child: const Text('Upload pic'),
//                 )
//                     : GestureDetector(
//                   // canvas-la tap panna deselect
//                   onTap: () => ref .read(selectedTextProvider.notifier).selectedText(null),
//
//
//                   child: SizedBox(
//                     child: Stack(
//                       clipBehavior: Clip.hardEdge,
//                       children: [
//                         Positioned.fill(
//                           child: Image.file(image, fit: BoxFit.cover),
//                         ),
//                         const Positioned.fill(child: TextLayersView()),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//
//             // bottom bar: Text button
//             if (image != null)
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 12),
//                 child: const Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(Icons.text_fields),
//                     SizedBox(height: 4),
//                     Text('Text', style: TextStyle(fontSize: 12)),
//                   ],
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }