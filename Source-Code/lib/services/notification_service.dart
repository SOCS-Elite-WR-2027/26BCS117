class AppNotification {
  const AppNotification({
    required this.id,
    required this.userId,
    required this.type,
    required this.title,
    required this.createdAt,
    this.isRead = false,
  });

  final String id;
  final String userId;
  final String type;
  final String title;
  final DateTime createdAt;
  final bool isRead;
}

/// In-app notifications for applications, acceptance, messages, photos, parcels,
/// maintenance reports, upcoming reminders, and missed tasks.
class NotificationService {
  final List<AppNotification> _items = [];

  List<AppNotification> forUser(String userId) =>
      _items.where((n) => n.userId == userId).toList();

  AppNotification push({
    required String userId,
    required String type,
    required String title,
  }) {
    final item = AppNotification(
      id: 'ntf-${DateTime.now().microsecondsSinceEpoch}',
      userId: userId,
      type: type,
      title: title,
      createdAt: DateTime.now(),
    );
    _items.add(item);
    return item;
  }

  void markRead(String notificationId) {
    final idx = _items.indexWhere((n) => n.id == notificationId);
    if (idx == -1) return;
    final old = _items[idx];
    _items[idx] = AppNotification(
      id: old.id,
      userId: old.userId,
      type: old.type,
      title: old.title,
      createdAt: old.createdAt,
      isRead: true,
    );
  }

  int unreadCount(String userId) =>
      _items.where((n) => n.userId == userId && !n.isRead).length;
}
