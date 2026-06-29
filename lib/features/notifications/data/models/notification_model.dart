import '../../domain/entities/notification_entity.dart';

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    required super.idNotification,
    required super.idClient,
    required super.type,
    required super.titre,
    required super.message,
    required super.estLue,
    super.referenceType,
    super.referenceId,
    super.lienAction,
    required super.dateCreation,
  });

  factory NotificationModel.fromSupabase(Map<String, dynamic> json) {
    return NotificationModel(
      idNotification: json['id_notification'] as int,
      idClient: json['id_client'] as String,
      type: json['type'] as String,
      titre: json['titre'] as String,
      message: json['message'] as String,
      estLue: json['est_lue'] as bool,
      referenceType: json['reference_type'] as String?,
      referenceId: json['reference_id'] as int?,
      lienAction: json['lien_action'] as String?,
      dateCreation: DateTime.parse(json['date_creation'] as String),
    );
  }
}
