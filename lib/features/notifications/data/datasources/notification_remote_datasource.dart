import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import '../models/notification_model.dart';

class NotificationRemoteDataSource {
  final supabase.SupabaseClient _client;

  NotificationRemoteDataSource(this._client);

  Stream<List<NotificationModel>> getNotifications(String idClient) {
    return _client
        .from('notifications')
        .stream(primaryKey: ['id_notification'])
        .eq('id_client', idClient)
        .order('date_creation')
        .map((data) => data.map((json) => NotificationModel.fromSupabase(json)).toList());
  }

  Future<void> markAsRead(int idNotification) async {
    await _client
        .from('notifications')
        .update({'est_lue': true})
        .eq('id_notification', idNotification);
  }

  Stream<int> getUnreadCount(String idClient) {
    return _client
        .from('notifications')
        .stream(primaryKey: ['id_notification'])
        .eq('id_client', idClient)
        .map((data) => data.where((n) => n['est_lue'] == false).length);
  }
}
