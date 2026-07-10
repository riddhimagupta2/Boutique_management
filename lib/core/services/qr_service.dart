import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/order_model.dart';

class QrService extends GetxService {
  static QrService get to => Get.find();

  String trackingUrl(OrderModel order) =>
      'https://silhouette-boutique.web.app/track?orderId=${order.id}';

  void showQrSheet(BuildContext context, OrderModel order) {
    final url = trackingUrl(order);
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              order.orderNumber,
              style: const TextStyle(fontSize: 14, letterSpacing: 2, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              order.customerName,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            QrImageView(
              data: url,
              size: 200,
              version: QrVersions.auto,
              eyeStyle: const QrEyeStyle(
                eyeShape: QrEyeShape.square,
                color: Colors.black,
              ),
              dataModuleStyle: const QrDataModuleStyle(
                dataModuleShape: QrDataModuleShape.square,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () async => await shareViaWhatsApp(order),
              icon: const Icon(Icons.share),
              label: const Text('Share on WhatsApp'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> shareViaWhatsApp(OrderModel order) async {
    final url = trackingUrl(order);
    final msg = Uri.encodeComponent(
      'Hello ${order.customerName}!\n\n'
      'Your order *${order.orderNumber}* status can be tracked here:\n'
      '$url\n\n'
      'Thank you for styling with Silhouette Boutique!',
    );


    String phone = order.customerMobile.replaceAll(RegExp(r'[\s\-()+]'), '');
    if (!phone.startsWith('91') && phone.length == 10) {
      phone = '91$phone';

      final waUrl = Uri.parse('https://wa.me/$phone?text=$msg');

      try {
        await launchUrl(waUrl, mode: LaunchMode.externalApplication);
      } catch (e) {
        Get.snackbar(
          'WhatsApp Error',
          'Could not open WhatsApp. Please check if it is installed.',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    }
  }
}
