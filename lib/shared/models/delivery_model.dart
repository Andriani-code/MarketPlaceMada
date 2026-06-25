import '../enums/delivery_mode.dart';
import '../enums/delivery_status.dart';

class DeliveryModel {
  final int id;
  final DeliveryMode mode;
  final DeliveryStatus statut;
  final String? numeroSuivi;

  DeliveryModel({
    required this.id,
    required this.mode,
    required this.statut,
    this.numeroSuivi,
  });
}