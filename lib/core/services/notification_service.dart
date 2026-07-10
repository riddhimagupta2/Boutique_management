import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../models/notification_model.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class NotificationService extends GetxService {
  static NotificationService get to => Get.find();

  final FirestoreService _db = FirestoreService.instance;
  final AuthService _auth = AuthService.instance;

  final RxList<NotificationModel> notificationsList = <NotificationModel>[].obs;
  final RxInt unreadCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    listenToNotifications();
  }

  void listenToNotifications() {
    final user = _auth.currentUser;
    if (user == null) return;

    _db.firestore
        .collection('notifications')
        .where('ownerId', isEqualTo: user.uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen((snap) {
      final list = snap.docs.map((doc) => NotificationModel.fromMap(doc.data())).toList();
      notificationsList.value = list;
      unreadCount.value = list.where((n) => !n.isRead).length;
    });
  }

  Future<void> sendNotification({
    required String title,
    required String body,
    required String type,
    String? referenceId,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final id = const Uuid().v4();
    final newNotif = NotificationModel(
      id: id,
      ownerId: user.uid,
      title: title,
      body: body,
      type: type,
      referenceId: referenceId,
      isRead: false,
      createdAt: DateTime.now(),
    );

    await _db.firestore.collection('notifications').doc(id).set(newNotif.toMap());
  }

  Future<void> markAsRead(String id) async {
    await _db.firestore.collection('notifications').doc(id).update({'isRead': true});
  }

  Future<void> markAllAsRead() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final batch = _db.firestore.batch();
    final unreadDocs = await _db.firestore
        .collection('notifications')
        .where('ownerId', isEqualTo: user.uid)
        .where('isRead', isEqualTo: false)
        .get();

    for (var doc in unreadDocs.docs) {
      batch.update(doc.reference, {'isRead': true});
    }

    await batch.commit();
  }

  Future<void> deleteNotification(String id) async {
    await _db.firestore.collection('notifications').doc(id).delete();
  }
}
