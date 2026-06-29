import 'package:equatable/equatable.dart';

class NotificationEntity extends Equatable {
  final int idNotification;
  final String idClient;
  final String type;
  final String titre;
  final String message;
  final bool estLue;
  final String? referenceType;
  final int? referenceId;
  final String? lienAction;
  final DateTime dateCreation;

  const NotificationEntity({
    required this.idNotification,
    required this.idClient,
    required this.type,
    required this.titre,
    required this.message,
    required this.estLue,
    this.referenceType,
    this.referenceId,
    this.lienAction,
    required this.dateCreation,
  });

  @override
  List<Object?> get props => [
        idNotification,
        idClient,
        type,
        titre,
        message,
        estLue,
        referenceType,
        referenceId,
        lienAction,
        dateCreation,
      ];
}
