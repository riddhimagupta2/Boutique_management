// import 'package:flutter/material.dart';
//
// import '../../data/models/oder_status.dart';
// import '../../data/models/order_model.dart';
//
// class StatusChip extends StatelessWidget {
//   final OrderStatus status;
//   const StatusChip({super.key, required this.status});
//
//   static const _config = {
//     OrderStatus.received: ('Received', Color(0xFFEEEDF8), Color(0xFF4A4A7A)),
//     OrderStatus.measurementTaken: (
//       'Measurement',
//       Color(0xFFF3EEEC),
//       Color(0xFF7A5A44),
//     ),
//     OrderStatus.cutting: ('Cutting', Color(0xFFF3EEEC), Color(0xFF7A4A44)),
//     OrderStatus.stitching: ('Stitching', Color(0xFFEEF3EC), Color(0xFF4A7A44)),
//     OrderStatus.embroidery: (
//       'Embroidery',
//       Color(0xFFEEEDF8),
//       Color(0xFF4A4A7A),
//     ),
//     OrderStatus.trial: ('Trial', Color(0xFFF5EEF5), Color(0xFF7A4A7A)),
//     OrderStatus.readyForDelivery: (
//       'Ready ✓',
//       Color(0xFFF0EBE2),
//       Color(0xFF7A6044),
//     ),
//     OrderStatus.delivered: ('Delivered', Color(0xFFF0F0F0), Color(0xFF888888)),
//   };
//
//   @override
//   Widget build(BuildContext context) {
//     final (label, bg, fg) = _config[status]!;
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//       decoration: BoxDecoration(
//         color: bg,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 5,
//             height: 5,
//             margin: const EdgeInsets.only(right: 5),
//             decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
//           ),
//           Text(
//             label,
//             style: TextStyle(
//               color: fg,
//               fontSize: 10,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
