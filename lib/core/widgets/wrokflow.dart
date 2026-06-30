// import 'package:flutter/material.dart';
//
// import '../../config/theme/app_colour.dart';
// import '../../data/models/oder_status.dart';
// import '../../data/models/order_model.dart';
//
//
//
// class Workflow extends StatelessWidget {
//   final OrderStatus currentStatus;
//   const Workflow({super.key, required this.currentStatus});
//
//   static const _stages = OrderStatus.values;
//
//   static const _labels = [
//     'Received', 'Measurement', 'Cutting',
//     'Stitching', 'Embroidery', 'Trial',
//     'Ready', 'Delivered',
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final currentIdx = _stages.indexOf(currentStatus);
//     return Card(
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: List.generate(_stages.length, (i) {
//             final isDone   = i <  currentIdx;
//             final isActive = i == currentIdx;
//             final dotColor = isDone   ? const Color(0xFF9AAB8E)
//                 : isActive ? AppColors.gold
//                 : const Color(0xFFD4CDC4);
//             return Row(children: [
//               Column(children: [
//                 AnimatedContainer(
//                   duration: const Duration(milliseconds: 300),
//                   width: 14, height: 14,
//                   decoration: BoxDecoration(
//                     color: dotColor, shape: BoxShape.circle,
//                     boxShadow: isActive ? [
//                       BoxShadow(color: AppColors.gold.withOpacity(0.4),
//                           blurRadius: 8, spreadRadius: 2)
//                     ] : null,
//                   ),
//                 ),
//                 if (i < _stages.length - 1)
//                   Container(width: 1, height: 24,
//                       color: isDone ? const Color(0xFF9AAB8E)
//                           : const Color(0xFFD4CDC4)),
//               ]),
//               const SizedBox(width: 12),
//               Expanded(child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8),
//                 child: Text(_labels[i],
//                   style: TextStyle(
//                     fontSize: 13,
//                     fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
//                     color: isDone   ? const Color(0xFF1A1410)
//                         : isActive ? const Color(0xFF1A1410)
//                         : const Color(0xFFBBBBBB),
//                   ),
//                 ),
//               )),
//             ]);
//           }),
//         ),
//       ),
//     );
//   }
// }