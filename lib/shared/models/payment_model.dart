import '../enums/payment_mode.dart';
import '../enums/payment_status.dart';

class PaymentModel {
  final int id;
  final double montant;
  final PaymentMode mode;
  final PaymentStatus statut;

  PaymentModel({
    required this.id,
    required this.montant,
    required this.mode,
    required this.statut,
  });
}