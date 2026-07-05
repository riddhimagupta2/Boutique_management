import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../../core/services/firestore_service.dart';

class DashboardController extends GetxController {
  final FirestoreService _db = FirestoreService.instance;

  final RxBool loading = true.obs;

  final RxInt todayDeliveries = 0.obs;
  final RxInt overdueOrders = 0.obs;
  final RxInt thisWeekOrders = 0.obs;
  final RxInt inProgress = 0.obs;
  final RxInt customers = 0.obs;

  final RxDouble revenue = 0.0.obs;

  final RxList<QueryDocumentSnapshot> recentOrders =
      <QueryDocumentSnapshot>[].obs;

  StreamSubscription? _customerSubscription;
  StreamSubscription? _orderSubscription;
  StreamSubscription? _paymentSubscription;
  StreamSubscription? _recentOrderSubscription;

  @override
  void onInit() {
    super.onInit();
    _listenCustomers();
    _listenOrders();
    _listenPayments();
    _listenRecentOrders();
  }

  void _listenCustomers() {
    _customerSubscription =
        _db.customers.snapshots().listen((QuerySnapshot snapshot) {
          customers.value = snapshot.docs.length;
        });
  }

  void _listenOrders() {
    _orderSubscription =
        _db.orders.snapshots().listen((QuerySnapshot snapshot) {
          final docs = snapshot.docs;

          final now = DateTime.now();
          final today =
          DateTime(now.year, now.month, now.day);

          final weekEnd = today.add(const Duration(days: 7));

          int todayCount = 0;
          int overdueCount = 0;
          int weekCount = 0;
          int progressCount = 0;

          for (final doc in docs) {
            final data = doc.data() as Map<String, dynamic>;

            final status =
            (data['status'] ?? '').toString().toLowerCase();

            final Timestamp? timestamp =
            data['deliveryDate'] as Timestamp?;

            if (timestamp == null) continue;

            final delivery = timestamp.toDate();

            final deliveryDay = DateTime(
              delivery.year,
              delivery.month,
              delivery.day,
            );

            if (deliveryDay.isAtSameMomentAs(today)) {
              todayCount++;
            }

            if (deliveryDay.isBefore(today) &&
                status != 'delivered') {
              overdueCount++;
            }

            if (!deliveryDay.isBefore(today) &&
                deliveryDay.isBefore(weekEnd)) {
              weekCount++;
            }

            if ([
              'cutting',
              'stitching',
              'embroidery',
              'trial',
            ].contains(status)) {
              progressCount++;
            }
          }

          todayDeliveries.value = todayCount;
          overdueOrders.value = overdueCount;
          thisWeekOrders.value = weekCount;
          inProgress.value = progressCount;
        });
  }

  void _listenPayments() {
    _paymentSubscription =
        _db.payments.snapshots().listen((QuerySnapshot snapshot) {
          double total = 0;

          for (final doc in snapshot.docs) {
            final data = doc.data() as Map<String, dynamic>;

            total +=
                (data['amount'] as num? ?? 0).toDouble();
          }

          revenue.value = total;
        });
  }

  void _listenRecentOrders() {
    _recentOrderSubscription = _db.orders
        .orderBy('createdAt', descending: true)
        .limit(5)
        .snapshots()
        .listen(
          (snapshot) {
        recentOrders.assignAll(snapshot.docs);
        loading.value = false;
      },
      onError: (error) {
        loading.value = false;
      },
    );
  }
  Future<void> loadDashboard() async {
    // RefreshIndicator requires a Future.
    // Since listeners are already active,
    // simply wait briefly.
    await Future.delayed(const Duration(milliseconds: 500));
  }

  @override
  void onClose() {
    _customerSubscription?.cancel();
    _orderSubscription?.cancel();
    _paymentSubscription?.cancel();
    _recentOrderSubscription?.cancel();

    super.onClose();
  }
}