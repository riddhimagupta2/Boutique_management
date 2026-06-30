import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../config/theme/app_colour.dart';

class RecentOrdersTable extends StatelessWidget {
  final List<QueryDocumentSnapshot> orders;
  final VoidCallback? onViewAll;

  const RecentOrdersTable({super.key, required this.orders, this.onViewAll});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          /// Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            child: Row(
              children: [
                Text(
                  "Recent Orders",
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                InkWell(
                  onTap: onViewAll,
                  child: Text(
                    "VIEW ALL",
                    style: GoogleFonts.poppins(
                      color: AppColors.gold,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Divider(color: AppColors.border, height: 1),

          /// Table Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            color: Colors.grey.shade100,
            child: Row(
              children: [
                Expanded(flex: 2, child: Text("ORDER", style: _headerStyle())),

                Expanded(
                  flex: 2,
                  child: Text("CUSTOMER", style: _headerStyle()),
                ),

                Expanded(
                  flex: 3,
                  child: Text("GARMENT", style: _headerStyle()),
                ),
              ],
            ),
          ),

          if (orders.isEmpty)
            Padding(
              padding: const EdgeInsets.all(30),
              child: Text("No Orders Found", style: GoogleFonts.poppins()),
            ),

          ...orders.map((doc) => _OrderRow(doc: doc)),
        ],
      ),
    );
  }

  TextStyle _headerStyle() {
    return GoogleFonts.poppins(
      fontWeight: FontWeight.w600,
      fontSize: 12,
      color: Colors.grey.shade700,
      letterSpacing: 1,
    );
  }
}

class _OrderRow extends StatelessWidget {
  final QueryDocumentSnapshot doc;

  const _OrderRow({required this.doc});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Text(
                  doc['orderNo'] ?? "-",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                ),
              ),

              Expanded(
                flex: 2,
                child: Text(
                  doc['customerName'] ?? "-",
                  style: GoogleFonts.poppins(),
                ),
              ),

              Expanded(
                flex: 3,
                child: Text(
                  doc['garment'] ?? "-",
                  style: GoogleFonts.poppins(),
                ),
              ),
            ],
          ),
        ),

        Divider(color: AppColors.border, height: 1),
      ],
    );
  }
}
