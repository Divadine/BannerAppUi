// import 'package:flutter/material.dart';
//
// class TextPanel extends StatelessWidget {
//   const TextPanel({super.key, required this.onClose});
//   final VoidCallback onClose;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.white,
//       padding: const EdgeInsets.all(12),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Row(
//             children: [
//               const Text('Text',
//                   style: TextStyle(fontWeight: FontWeight.bold)),
//               const Spacer(),
//               IconButton(onPressed: onClose, icon: const Icon(Icons.close)),
//             ],
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               ElevatedButton(onPressed: () {}, child: const Text('Add text')),
//               ElevatedButton(onPressed: () {}, child: const Text('Font')),
//               ElevatedButton(onPressed: () {}, child: const Text('Color')),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }