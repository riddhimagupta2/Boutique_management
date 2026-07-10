import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/order_model.dart';
import '../models/customer_model.dart';

class PdfService {
  Future<void> generateInvoicePdf({required OrderModel order}) async {
    CustomerModel? customer;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('customers')
          .doc(order.customerId)
          .get();
      if (doc.exists) {
        customer = CustomerModel.fromDoc(doc);
      }
    } catch (_) {}

    String boutiquePhone = "+91 98765 43210";
    String boutiqueEmail = "contact@silhouette.com";
    String boutiqueAddress = "123 Luxury Couture Lane, Fashion City";
    String boutiqueName = "SILHOUETTE BOUTIQUE";

    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        final userDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(currentUser.uid)
            .get();
        if (userDoc.exists) {
          final data = userDoc.data();
          if (data != null) {
            boutiqueName = (data['boutiqueName'] ?? boutiqueName)
                .toString()
                .toUpperCase();
            boutiquePhone = data['phone'] ?? boutiquePhone;
            boutiqueEmail = data['email'] ?? boutiqueEmail;
            boutiqueAddress = data['address'] ?? boutiqueAddress;
          }
        }
      }
    } catch (_) {}

    final pdf = pw.Document();

    final primaryColor = PdfColor.fromHex('#D4AF37');
    final secondaryColor = PdfColor.fromHex('#8B5E3C');
    final textDark = PdfColor.fromHex('#2E2E2E');
    final textLight = PdfColor.fromHex('#7A7269');
    final bgLight = PdfColor.fromHex('#FAF8F4');

    final measures = customer?.measurements ?? {};
    final hasMeasures = measures.values.any(
      (v) => v != null && v.toString().trim().isNotEmpty,
    );

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        header: (pw.Context context) {
          return pw.Column(
            children: [
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        boutiqueName,
                        style: pw.TextStyle(
                          fontSize: 22,
                          fontWeight: pw.FontWeight.bold,
                          color: secondaryColor,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        'Premium Stitching & Design House',
                        style: pw.TextStyle(
                          fontSize: 10,
                          fontStyle: pw.FontStyle.italic,
                          color: textLight,
                        ),
                      ),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        'INVOICE',
                        style: pw.TextStyle(
                          fontSize: 26,
                          fontWeight: pw.FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        'Order: ${order.orderNumber}',
                        style: pw.TextStyle(
                          fontSize: 11,
                          fontWeight: pw.FontWeight.bold,
                          color: textDark,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              pw.SizedBox(height: 12),
              pw.Divider(color: primaryColor, thickness: 1.5),
              pw.SizedBox(height: 16),
            ],
          );
        },
        footer: (pw.Context context) {
          return pw.Column(
            children: [
              pw.Divider(color: PdfColors.grey300),
              pw.SizedBox(height: 8),
              pw.Center(
                child: pw.Text(
                  'Thank you for designing with us!\n$boutiqueName · High-Fashion Stitching & Couture',
                  style: pw.TextStyle(fontSize: 8, color: textLight),
                  textAlign: pw.TextAlign.center,
                ),
              ),
            ],
          );
        },
        build: (pw.Context context) {
          return [
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'CLIENT DETAILS',
                        style: pw.TextStyle(
                          fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: textLight,
                        ),
                      ),
                      pw.SizedBox(height: 6),
                      pw.Text(
                        order.customerName,
                        style: pw.TextStyle(
                          fontSize: 13,
                          fontWeight: pw.FontWeight.bold,
                          color: textDark,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        'Phone: ${order.customerMobile}',
                        style: pw.TextStyle(fontSize: 10, color: textDark),
                      ),
                      if (customer?.address.isNotEmpty == true) ...[
                        pw.SizedBox(height: 4),
                        pw.Text(
                          'Address: ${customer!.address}',
                          style: pw.TextStyle(fontSize: 10, color: textDark),
                        ),
                      ],
                    ],
                  ),
                ),
                pw.SizedBox(width: 24),
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        'BOUTIQUE DETAILS',
                        style: pw.TextStyle(
                          fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: textLight,
                        ),
                      ),
                      pw.SizedBox(height: 6),
                      pw.Text(
                        boutiquePhone,
                        style: pw.TextStyle(fontSize: 10, color: textDark),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        boutiqueEmail,
                        style: pw.TextStyle(fontSize: 10, color: textDark),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        boutiqueAddress,
                        style: pw.TextStyle(fontSize: 9, color: textLight),
                        textAlign: pw.TextAlign.right,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            pw.SizedBox(height: 16),

            pw.Container(
              padding: const pw.EdgeInsets.all(10),
              decoration: pw.BoxDecoration(
                color: bgLight,
                borderRadius: pw.BorderRadius.circular(8),
              ),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    'Booked: ${DateFormat('dd MMM yyyy').format(order.bookingDate)}',
                    style: pw.TextStyle(fontSize: 10, color: textDark),
                  ),
                  pw.Text(
                    'Delivery Target: ${DateFormat('dd MMM yyyy').format(order.deliveryDate)}',
                    style: pw.TextStyle(
                      fontSize: 10,
                      fontWeight: pw.FontWeight.bold,
                      color: order.isOverdue ? PdfColors.red900 : textDark,
                    ),
                  ),
                ],
              ),
            ),

            pw.SizedBox(height: 20),

            if (hasMeasures) ...[
              pw.Text(
                'MEASUREMENTS (inches)',
                style: pw.TextStyle(
                  fontSize: 10,
                  fontWeight: pw.FontWeight.bold,
                  color: textLight,
                ),
              ),
              pw.SizedBox(height: 8),
              pw.Table(
                border: pw.TableBorder.all(
                  color: PdfColors.grey300,
                  width: 0.5,
                ),
                children: [
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: bgLight),
                    children: measures.keys.map((key) {
                      return pw.Padding(
                        padding: const pw.EdgeInsets.all(6),
                        child: pw.Text(
                          key.toUpperCase(),
                          style: pw.TextStyle(
                            fontSize: 8,
                            fontWeight: pw.FontWeight.bold,
                          ),
                          textAlign: pw.TextAlign.center,
                        ),
                      );
                    }).toList(),
                  ),
                  pw.TableRow(
                    children: measures.values.map((val) {
                      return pw.Padding(
                        padding: const pw.EdgeInsets.all(6),
                        child: pw.Text(
                          val?.toString() ?? '-',
                          style: pw.TextStyle(
                            fontSize: 10,
                            fontWeight: pw.FontWeight.bold,
                          ),
                          textAlign: pw.TextAlign.center,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
              pw.SizedBox(height: 20),
            ],

            pw.Text(
              'ORDER ITEMS',
              style: pw.TextStyle(
                fontSize: 10,
                fontWeight: pw.FontWeight.bold,
                color: textLight,
              ),
            ),
            pw.SizedBox(height: 8),
            pw.Table(
              border: const pw.TableBorder(
                bottom: pw.BorderSide(color: PdfColors.grey300, width: 0.5),
                horizontalInside: pw.BorderSide(
                  color: PdfColors.grey200,
                  width: 0.5,
                ),
              ),
              columnWidths: {
                0: const pw.FlexColumnWidth(3),
                1: const pw.FlexColumnWidth(1),
                2: const pw.FlexColumnWidth(1.5),
                3: const pw.FlexColumnWidth(1.5),
              },
              children: [
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: bgLight),
                  children: [
                    pw.Padding(
                      padding: const pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Item Description',
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    pw.Padding(
                      padding: const pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Qty',
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          fontSize: 10,
                        ),
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: const pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Rate',
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          fontSize: 10,
                        ),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                    pw.Padding(
                      padding: const pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Amount',
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          fontSize: 10,
                        ),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                ...order.items.map((item) {
                  return pw.TableRow(
                    children: [
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              '${item.itemName} (${item.workType})',
                              style: pw.TextStyle(
                                fontWeight: pw.FontWeight.bold,
                                fontSize: 10,
                              ),
                            ),
                            if (item.notes.isNotEmpty)
                              pw.Text(
                                item.notes,
                                style: pw.TextStyle(
                                  fontSize: 8,
                                  color: textLight,
                                ),
                              ),
                          ],
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Text(
                          '1',
                          style: pw.TextStyle(fontSize: 10),
                          textAlign: pw.TextAlign.center,
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Text(
                          'Rs. ${item.price.toStringAsFixed(2)}',
                          style: pw.TextStyle(fontSize: 10),
                          textAlign: pw.TextAlign.right,
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Text(
                          'Rs. ${item.price.toStringAsFixed(2)}',
                          style: pw.TextStyle(fontSize: 10),
                          textAlign: pw.TextAlign.right,
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ],
            ),

            pw.SizedBox(height: 20),

            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(
                  flex: 4,
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      if (order.remarks.isNotEmpty) ...[
                        pw.Text(
                          'Remarks:',
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 9,
                            color: textLight,
                          ),
                        ),
                        pw.Text(
                          order.remarks,
                          style: pw.TextStyle(fontSize: 9, color: textDark),
                        ),
                      ],
                      pw.SizedBox(height: 12),
                      pw.Container(
                        width: 80,
                        height: 80,
                        child: pw.BarcodeWidget(
                          barcode: pw.Barcode.qrCode(),
                          data: 'boutique-order:${order.id}',
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        'Scan to track order status',
                        style: pw.TextStyle(fontSize: 8, color: textLight),
                      ),
                    ],
                  ),
                ),
                pw.Expanded(
                  flex: 3,
                  child: pw.Column(
                    children: [
                      _summaryRow('Subtotal', order.totalAmount, textDark),
                      _summaryRow(
                        'Advance Paid',
                        order.advanceAmount,
                        secondaryColor,
                      ),
                      pw.Divider(color: PdfColors.grey300),
                      _summaryRow(
                        'Balance Due',
                        order.balanceAmount,
                        order.balanceAmount > 0 ? primaryColor : textDark,
                        isBold: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ];
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name: 'Invoice_${order.orderNumber}.pdf',
    );
  }

  Future<void> generateReportPdf({
    required List<OrderModel> orders,
    required String filterTitle,
    required double revenue,
    required double collected,
    required double balance,
    required Map<String, int> counts,
  }) async {
    final pdf = pw.Document();

    final primaryColor = PdfColor.fromHex('#D4AF37');
    final secondaryColor = PdfColor.fromHex('#8B5E3C');
    final textDark = PdfColor.fromHex('#2E2E2E');
    final textLight = PdfColor.fromHex('#7A7269');

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'SILHOUETTE BOUTIQUE REPORTS',
                        style: pw.TextStyle(
                          fontSize: 20,
                          fontWeight: pw.FontWeight.bold,
                          color: secondaryColor,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        'Performance Period: $filterTitle',
                        style: pw.TextStyle(fontSize: 11, color: textLight),
                      ),
                    ],
                  ),
                  pw.Text(
                    DateFormat('dd MMM yyyy').format(DateTime.now()),
                    style: pw.TextStyle(fontSize: 11, color: textLight),
                  ),
                ],
              ),

              pw.SizedBox(height: 16),
              pw.Divider(color: primaryColor, thickness: 1.5),
              pw.SizedBox(height: 16),

              pw.Text(
                'FINANCIAL PERFORMANCE',
                style: pw.TextStyle(
                  fontSize: 11,
                  fontWeight: pw.FontWeight.bold,
                  color: textLight,
                ),
              ),
              pw.SizedBox(height: 8),
              pw.Row(
                children: [
                  _statBox(
                    'Revenue',
                    'Rs. ${revenue.toStringAsFixed(2)}',
                    secondaryColor,
                  ),
                  pw.SizedBox(width: 10),
                  _statBox(
                    'Collected',
                    'Rs. ${collected.toStringAsFixed(2)}',
                    PdfColors.green900,
                  ),
                  pw.SizedBox(width: 10),
                  _statBox(
                    'Outstanding',
                    'Rs. ${balance.toStringAsFixed(2)}',
                    primaryColor,
                  ),
                ],
              ),

              pw.SizedBox(height: 20),

              pw.Text(
                'OPERATIONAL SUMMARY',
                style: pw.TextStyle(
                  fontSize: 11,
                  fontWeight: pw.FontWeight.bold,
                  color: textLight,
                ),
              ),
              pw.SizedBox(height: 8),
              pw.Row(
                children: counts.entries.map((entry) {
                  return pw.Expanded(
                    child: pw.Container(
                      margin: const pw.EdgeInsets.symmetric(horizontal: 4),
                      padding: const pw.EdgeInsets.all(10),
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(color: PdfColors.grey300),
                        borderRadius: pw.BorderRadius.circular(6),
                      ),
                      child: pw.Column(
                        children: [
                          pw.Text(
                            entry.key,
                            style: pw.TextStyle(fontSize: 9, color: textLight),
                          ),
                          pw.SizedBox(height: 4),
                          pw.Text(
                            '${entry.value}',
                            style: pw.TextStyle(
                              fontSize: 16,
                              fontWeight: pw.FontWeight.bold,
                              color: textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),

              pw.SizedBox(height: 24),

              pw.Text(
                'ORDERS IN RANGE (${orders.length})',
                style: pw.TextStyle(
                  fontSize: 11,
                  fontWeight: pw.FontWeight.bold,
                  color: textLight,
                ),
              ),
              pw.SizedBox(height: 8),
              pw.Table(
                border: const pw.TableBorder(
                  bottom: pw.BorderSide(color: PdfColors.grey300, width: 0.5),
                  horizontalInside: pw.BorderSide(
                    color: PdfColors.grey200,
                    width: 0.5,
                  ),
                ),
                columnWidths: {
                  0: const pw.FlexColumnWidth(2),
                  1: const pw.FlexColumnWidth(2.5),
                  2: const pw.FlexColumnWidth(2),
                  3: const pw.FlexColumnWidth(2),
                  4: const pw.FlexColumnWidth(1.5),
                },
                children: [
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.grey100),
                    children: [
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(6),
                        child: pw.Text(
                          'Order #',
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 9,
                          ),
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(6),
                        child: pw.Text(
                          'Customer',
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 9,
                          ),
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(6),
                        child: pw.Text(
                          'Delivery Date',
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 9,
                          ),
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(6),
                        child: pw.Text(
                          'Status',
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 9,
                          ),
                          textAlign: pw.TextAlign.center,
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(6),
                        child: pw.Text(
                          'Amount',
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 9,
                          ),
                          textAlign: pw.TextAlign.right,
                        ),
                      ),
                    ],
                  ),
                  ...orders.map((o) {
                    return pw.TableRow(
                      children: [
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(6),
                          child: pw.Text(
                            o.orderNumber,
                            style: pw.TextStyle(fontSize: 9),
                          ),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(6),
                          child: pw.Text(
                            o.customerName,
                            style: pw.TextStyle(fontSize: 9),
                          ),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(6),
                          child: pw.Text(
                            DateFormat('dd MMM yyyy').format(o.deliveryDate),
                            style: pw.TextStyle(fontSize: 9),
                          ),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(6),
                          child: pw.Text(
                            o.status.toUpperCase(),
                            style: pw.TextStyle(fontSize: 8),
                            textAlign: pw.TextAlign.center,
                          ),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(6),
                          child: pw.Text(
                            'Rs. ${o.totalAmount.toStringAsFixed(2)}',
                            style: pw.TextStyle(fontSize: 9),
                            textAlign: pw.TextAlign.right,
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ],
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name: 'Report_${filterTitle.replaceAll(' ', '_')}.pdf',
    );
  }

  pw.Widget _summaryRow(
    String label,
    double amount,
    PdfColor color, {
    bool isBold = false,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(
              fontSize: 10,
              fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
          pw.Text(
            'Rs. ${amount.toStringAsFixed(2)}',
            style: pw.TextStyle(
              fontSize: 10,
              fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _statBox(String label, String value, PdfColor color) {
    return pw.Expanded(
      child: pw.Container(
        padding: const pw.EdgeInsets.all(12),
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: PdfColors.grey300),
          borderRadius: pw.BorderRadius.circular(8),
        ),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              label,
              style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
            ),
            pw.SizedBox(height: 4),
            pw.Text(
              value,
              style: pw.TextStyle(
                fontSize: 14,
                fontWeight: pw.FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
