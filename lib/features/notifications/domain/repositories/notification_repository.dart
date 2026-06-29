import '../entities/notification_entity.dart';

abstract class NotificationRepository {
  Stream<List<NotificationEntity>> getNotifications(String idClient);
  Future<void> markAsRead(int idNotification);
  Stream<int> getUnreadCount(String idClient);
}
