import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:marketplacemada/features/notifications/domain/usecases/mark_as_read_usecase.dart';
import 'package:marketplacemada/features/notifications/domain/usecases/get_unread_count_usecase.dart';
import 'package:marketplacemada/features/notifications/domain/entities/notification_entity.dart';
import 'package:marketplacemada/features/notifications/presentation/bloc/notification_event.dart';
import 'package:marketplacemada/features/notifications/presentation/bloc/notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final GetNotificationsUseCase getNotificationsUseCase;
  final MarkAsReadUseCase markAsReadUseCase;
  final GetUnreadCountUseCase getUnreadCountUseCase;

  StreamSubscription? _notificationsSubscription;
  StreamSubscription? _unreadCountSubscription;

  List<NotificationEntity> _notifications = [];
  int _unreadCount = 0;

  NotificationBloc({
    required this.getNotificationsUseCase,
    required this.markAsReadUseCase,
    required this.getUnreadCountUseCase,
  }) : super(NotificationInitial()) {
    on<LoadNotifications>(_onLoadNotifications);
    on<MarkNotificationAsRead>(_onMarkAsRead);
  }

  Future<void> _onLoadNotifications(
    LoadNotifications event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoading());
    
    await _notificationsSubscription?.cancel();
    await _unreadCountSubscription?.cancel();

    _notificationsSubscription = getNotificationsUseCase(event.idClient).listen(
      (notifications) {
        _notifications = notifications;
        _emitLoaded(emit);
      },
      onError: (e) => emit(NotificationError(e.toString())),
    );

    _unreadCountSubscription = getUnreadCountUseCase(event.idClient).listen(
      (count) {
        _unreadCount = count;
        _emitLoaded(emit);
      },
      onError: (e) => emit(NotificationError(e.toString())),
    );
  }

  void _emitLoaded(Emitter<NotificationState> emit) {
    // Only emit if we have both
    emit(NotificationLoaded(
      notifications: _notifications.cast(), // cast to NotificationEntity if needed
      unreadCount: _unreadCount,
    ));
  }

  Future<void> _onMarkAsRead(
    MarkNotificationAsRead event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      await markAsReadUseCase(event.idNotification);
    } catch (e) {
      emit(NotificationError(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _notificationsSubscription?.cancel();
    _unreadCountSubscription?.cancel();
    return super.close();
  }
}
