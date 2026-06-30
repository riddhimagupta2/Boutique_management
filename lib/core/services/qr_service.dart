// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:qr_flutter/qr_flutter.dart';
// import 'package:url_launcher/url_launcher.dart';
// import '../../config/utils/app_constants.dart';
// import '../../data/models/order_model.dart';
//
// class QrService extends GetxService {
//   String trackingUrl(OrderModel order) =>
//       '${AppConstants.webBaseUrl}/track?token=${order.publicToken}';
//
//   void showQrSheet(BuildContext context, OrderModel order) {
//     final url = trackingUrl(order);
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (_) => Padding(
//         padding: const EdgeInsets.all(28),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               order.orderNumber,
//               style: const TextStyle(fontSize: 14, letterSpacing: 2),
//             ),
//             Text(
//               order.customerName,
//               style: const TextStyle(fontFamily: 'Cormorant', fontSize: 22),
//             ),
//             const SizedBox(height: 20),
//             QrImageView(data: url, size: 220),
//             const SizedBox(height: 20),
//             ElevatedButton.icon(
//               onPressed: () async => await shareViaWhatsApp(order),
//               icon: const Icon(Icons.share),
//               label: const Text('Share on WhatsApp'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Future<void> shareViaWhatsApp(OrderModel order) async {
//     final url = trackingUrl(order);
//     final msg = Uri.encodeComponent(
//       'Assalam-o-Alaikum ${order.customerName}! 🧵\n\n'
//       'Your order *${order.orderNumber}* is ready to track.\n\n'
//       'Track here: $url\n\n'
//       '— Silhouette Boutique',
//     );
//
//     final phone = order.customerMobile.replaceAll(RegExp(r'[\s\-()]'), '');
//
//     final waUrl = Uri.parse('https://wa.me/$phone?text=$msg');
//
//     try {
//       await launchUrl(waUrl, mode: LaunchMode.externalApplication);
//     } catch (e) {
//       Get.snackbar(
//         'WhatsApp not available',
//         'Could not open WhatsApp. Please make sure it is installed.',
//         snackPosition: SnackPosition.BOTTOM,
//       );
//     }
//   }
// }
