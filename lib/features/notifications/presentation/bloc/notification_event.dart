import 'package:equatable/equatable.dart';

abstract class NotificationEvent extends Equatable {
  const NotificationEvent();

  @override
  List<Object?> get props => [];
}

class LoadNotifications extends NotificationEvent {
  final String idClient;

  const LoadNotifications(this.idClient);

  @override
  List<Object?> get props => [idClient];
}

class MarkNotificationAsRead extends NotificationEvent {
  final int idNotification;

  const MarkNotificationAsRead(this.idNotification);

  @override
  List<Object?> get props => [idNotification];
}

class NotificationsUpdated extends NotificationEvent {
  final List<dynamic> notifications;

  const NotificationsUpdated(this.notifications);

  @override
  List<Object?> get props => [notifications];
}
