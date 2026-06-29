import '../repositories/notification_repository.dart';
import '../entities/notification_entity.dart';

class GetNotificationsUseCase {
  final NotificationRepository repository;

  GetNotificationsUseCase(this.repository);

  Stream<List<NotificationEntity>> call(String idClient) {
    return repository.getNotifications(idClient);
  }
}
