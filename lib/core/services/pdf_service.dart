import 'dart:typed_data';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/order_model.dart';

class PdfService {
  Future<void> generateInvoicePdf({required OrderModel order}) async {
    final pdf = pw.Document();

    final primaryColor = PdfColor.fromHex('#D4AF37'); // Gold
    final secondaryColor = PdfColor.fromHex('#8B5E3C'); // Brown
    final textDark = PdfColor.fromHex('#2E2E2E');
    final textLight = PdfColor.fromHex('#7A7269');
    final bgLight = PdfColor.fromHex('#FAF8F4');

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return pw.Column(
            cross pw.CrossAxisAlignment.start,
            children: [
              // Header
              pw.Row(
                mainpw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    cross pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'SILHOUETTE BOUTIQUE',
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
                    cross pw.CrossAxisAlignment.end,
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

              pw.SizedBox(height: 16),
              pw.Divider(color: primaryColor, thickness: 1.5),
              pw.SizedBox(height: 16),

              // Customer and Order Metadata
              pw.Row(
                cross pw.CrossAxisAlignment.start,
                children: [
                  pw.Expanded(
                    child: pw.Column(
                      cross pw.CrossAxisAlignment.start,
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
                            fontSize: 14,
                            fontWeight: pw.FontWeight.bold,
                            color: textDark,
                          ),
                        ),
                        pw.SizedBox(height: 4),
                        pw.Text(
                          'Phone: ${order.customerMobile}',
                          style: pw.TextStyle(fontSize: 11, color: textDark),
                        ),
                      ],
                    ),
                  ),
                  pw.Expanded(
                    child: pw.Column(
                      cross pw.CrossAxisAlignment.end,
                      children: [
                        pw.Text(
                          'ORDER DATES',
                          style: pw.TextStyle(
                            fontSize: 9,
                            fontWeight: pw.FontWeight.bold,
                            color: textLight,
                          ),
                        ),
                        pw.SizedBox(height: 6),
                        pw.Text(
                          'Booked: ${DateFormat('dd MMM yyyy').format(order.bookingDate)}',
                          style: pw.TextStyle(fontSize: 11, color: textDark),
                        ),
                        pw.SizedBox(height: 4),
                        pw.Text(
                          'Delivery: ${DateFormat('dd MMM yyyy').format(order.deliveryDate)}',
                          style: pw.TextStyle(
                            fontSize: 11,
                            fontWeight: pw.FontWeight.bold,
                            color: order.isOverdue ? PdfColors.red900 : textDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              pw.SizedBox(height: 24),

              // Items Table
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
                  horizontalInside: pw.BorderSide(color: PdfColors.grey200, width: 0.5),
                ),
                columnWidths: {
                  0: const pw.FlexColumnWidth(3),
                  1: const pw.FlexColumnWidth(1),
                  2: const pw.FlexColumnWidth(1.5),
                  3: const pw.FlexColumnWidth(1.5),
                },
                children: [
                  // Table Header
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: bgLight),
                    children: [
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Text('Item Description', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10)),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Text('Qty', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10), textAlign: pw.TextAlign.center),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Text('Rate', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10), textAlign: pw.TextAlign.right),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Text('Amount', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10), textAlign: pw.TextAlign.right),
                      ),
                    ],
                  ),
                  // Table Body
                  ...order.items.map((item) {
                    return pw.TableRow(
                      children: [
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Column(
                            cross pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(item.workType, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10)),
                              if (item.description.isNotEmpty)
                                pw.Text(item.description, style: pw.TextStyle(fontSize: 8, color: textLight)),
                            ],
                          ),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text('${item.quantity}', fontSize: 10, textAlign: pw.TextAlign.center),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text('Rs. ${item.rate.toStringAsFixed(2)}', fontSize: 10, textAlign: pw.TextAlign.right),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text('Rs. ${item.amount.toStringAsFixed(2)}', fontSize: 10, textAlign: pw.TextAlign.right),
                        ),
                      ],
                    );
                  }).toList(),
                ],
              ),

              pw.SizedBox(height: 20),

              // Summary and Payments
              pw.Row(
                cross pw.CrossAxisAlignment.start,
                children: [
                  pw.Expanded(
                    flex: 4,
                    child: pw.Column(
                      cross pw.CrossAxisAlignment.start,
                      children: [
                        if (order.remarks.isNotEmpty) ...[
                          pw.Text('Remarks:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9, color: textLight)),
                          pw.Text(order.remarks, style: pw.TextStyle(fontSize: 9, color: textDark)),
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
                        pw.Text('Scan to track order status', style: pw.TextStyle(fontSize: 8, color: textLight)),
                      ],
                    ),
                  ),
                  pw.Expanded(
                    flex: 3,
                    child: pw.Column(
                      children: [
                        _summaryRow('Subtotal', order.totalAmount, textDark),
                        _summaryRow('Advance Paid', order.advanceAmount, secondaryColor),
                        pw.Divider(color: PdfColors.grey300),
                        _summaryRow('Balance Due', order.balanceAmount, order.balanceAmount > 0 ? primaryColor : textDark, isBold: true),
                      ],
                    ),
                  ),
                ],
              ),

              pw.Spacer(),

              // Footer
              pw.Center(
                child: pw.Text(
                  'Thank you for designing with us!\nSilhouette Boutique · High-Fashion Stitching & Couture',
                  style: pw.TextStyle(fontSize: 8, color: textLight),
                  textAlign: pw.TextAlign.center,
                ),
              ),
            ],
          );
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

    final primaryColor = PdfColor.fromHex('#D4AF37'); // Gold
    final secondaryColor = PdfColor.fromHex('#8B5E3C'); // Brown
    final textDark = PdfColor.fromHex('#2E2E2E');
    final textLight = PdfColor.fromHex('#7A7269');

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return pw.Column(
            cross pw.CrossAxisAlignment.start,
            children: [
              // Header
              pw.Row(
                mainpw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    cross pw.CrossAxisAlignment.start,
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

              // Stats Boxes
              pw.Text(
                'FINANCIAL PERFORMANCE',
                style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold, color: textLight),
              ),
              pw.SizedBox(height: 8),
              pw.Row(
                children: [
                  _statBox('Revenue', 'Rs. ${revenue.toStringAsFixed(2)}', secondaryColor),
                  pw.SizedBox(width: 10),
                  _statBox('Collected', 'Rs. ${collected.toStringAsFixed(2)}', PdfColors.green900),
                  pw.SizedBox(width: 10),
                  _statBox('Outstanding', 'Rs. ${balance.toStringAsFixed(2)}', primaryColor),
                ],
              ),

              pw.SizedBox(height: 20),

              // Operational Counts
              pw.Text(
                'OPERATIONAL SUMMARY',
                style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold, color: textLight),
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
                          pw.Text(entry.key, style: pw.TextStyle(fontSize: 9, color: textLight)),
                          pw.SizedBox(height: 4),
                          pw.Text(
                            '${entry.value}',
                            style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold, color: textDark),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),

              pw.SizedBox(height: 24),

              // List of Orders
              pw.Text(
                'ORDERS IN RANGE (${orders.length})',
                style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold, color: textLight),
              ),
              pw.SizedBox(height: 8),
              pw.Table(
                border: const pw.TableBorder(
                  bottom: pw.BorderSide(color: PdfColors.grey300, width: 0.5),
                  horizontalInside: pw.BorderSide(color: PdfColors.grey200, width: 0.5),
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
                        child: pw.Text('Order #', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9)),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(6),
                        child: pw.Text('Customer', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9)),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(6),
                        child: pw.Text('Delivery Date', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9)),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(6),
                        child: pw.Text('Status', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9), textAlign: pw.TextAlign.center),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(6),
                        child: pw.Text('Amount', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9), textAlign: pw.TextAlign.right),
                      ),
                    ],
                  ),
                  ...orders.map((o) {
                    return pw.TableRow(
                      children: [
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(6),
                          child: pw.Text(o.orderNumber, fontSize: 9),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(6),
                          child: pw.Text(o.customerName, fontSize: 9),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(6),
                          child: pw.Text(DateFormat('dd MMM yyyy').format(o.deliveryDate), fontSize: 9),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(6),
                          child: pw.Text(o.status.toUpperCase(), fontSize: 8, textAlign: pw.TextAlign.center),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(6),
                          child: pw.Text('Rs. ${o.totalAmount.toStringAsFixed(2)}', fontSize: 9, textAlign: pw.TextAlign.right),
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

  pw.Widget _summaryRow(String label, double amount, PdfColor color, {bool isBold = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        mainpw.MainAxisAlignment.spaceBetween,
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
          cross pw.CrossAxisAlignment.start,
          children: [
            pw.Text(label, style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600)),
            pw.SizedBox(height: 4),
            pw.Text(value, style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }
}
