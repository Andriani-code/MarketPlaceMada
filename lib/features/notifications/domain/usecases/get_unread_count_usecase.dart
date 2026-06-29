import '../repositories/notification_repository.dart';

class GetUnreadCountUseCase {
  final NotificationRepository repository;

  GetUnreadCountUseCase(this.repository);

  Stream<int> call(String idClient) {
    return repository.getUnreadCount(idClient);
  }
}
