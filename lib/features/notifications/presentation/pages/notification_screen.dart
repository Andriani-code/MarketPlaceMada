import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:marketplacemada/features/notifications/presentation/bloc/notification_state.dart';
import 'package:marketplacemada/features/notifications/presentation/bloc/notification_event.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/core/theme/app_theme.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<NotificationBloc>().add(LoadNotifications(authState.user.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: BlocBuilder<NotificationBloc, NotificationState>(
        builder: (context, state) {
          if (state is NotificationLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is NotificationError) {
            return Center(child: Text(state.message));
          }
          if (state is NotificationLoaded) {
            final notifications = state.notifications;
            if (notifications.isEmpty) {
              return const Center(child: Text('Aucune notification.'));
            }
            return ListView.builder(
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final n = notifications[index];
                return ListTile(
                  title: Text(n.titre),
                  subtitle: Text(n.message),
                  trailing: n.estLue
                      ? null
                      : const Icon(Icons.circle, color: Colors.red, size: 10),
                  onTap: () {
                    if (!n.estLue) {
                      context.read<NotificationBloc>().add(MarkNotificationAsRead(n.idNotification));
                    }
                  },
                );
              },
            );
          }
          return const Center(child: Text('Veuillez vous connecter.'));
        },
      ),
    );
  }
}
