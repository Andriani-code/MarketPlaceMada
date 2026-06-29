import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';
import '../datasources/notification_remote_datasource.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource remoteDataSource;

  NotificationRepositoryImpl(this.remoteDataSource);

  @override
  Stream<List<NotificationEntity>> getNotifications(String idClient) {
    return remoteDataSource.getNotifications(idClient);
  }

  @override
  Future<void> markAsRead(int idNotification) async {
    return await remoteDataSource.markAsRead(idNotification);
  }

  @override
  Stream<int> getUnreadCount(String idClient) {
    return remoteDataSource.getUnreadCount(idClient);
  }
}
