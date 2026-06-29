import '../repositories/notification_repository.dart';

class MarkAsReadUseCase {
  final NotificationRepository repository;

  MarkAsReadUseCase(this.repository);

  Future<void> call(int idNotification) async {
    return await repository.markAsRead(idNotification);
  }
}
