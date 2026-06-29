import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/paiement/domain/entities/paiement_entity.dart';

abstract class PaiementEvent extends Equatable {
  const PaiementEvent();

  @override
  List<Object?> get props => [];
}

class CreatePaiement extends PaiementEvent {
  final double montant;
  final String modePaiement;

  const CreatePaiement({
    required this.montant,
    required this.modePaiement,
  });

  @override
  List<Object?> get props => [montant, modePaiement];
}

class GetCompteMobileMoney extends PaiementEvent {
  final String idVendeur;

  const GetCompteMobileMoney(this.idVendeur);

  @override
  List<Object?> get props => [idVendeur];
}

class EnregistrerPreuve extends PaiementEvent {
  final int idPaiement;
  final String numeroExpediteur;
  final String referenceTransaction;
  final String? captureUrl;

  const EnregistrerPreuve({
    required this.idPaiement,
    required this.numeroExpediteur,
    required this.referenceTransaction,
    this.captureUrl,
  });

  @override
  List<Object?> get props => [
        idPaiement,
        numeroExpediteur,
        referenceTransaction,
        captureUrl,
      ];
}

class GetPaiementsEnAttente extends PaiementEvent {
  final String idArtisan;

  const GetPaiementsEnAttente(this.idArtisan);

  @override
  List<Object?> get props => [idArtisan];
}

class UpdateStatutPaiement extends PaiementEvent {
  final int idPaiement;
  final StatutPaiement nouveauStatut;
  final int idCommande;

  const UpdateStatutPaiement({
    required this.idPaiement,
    required this.nouveauStatut,
    required this.idCommande,
  });

  @override
  List<Object?> get props => [idPaiement, nouveauStatut, idCommande];
}

class ResetPaiement extends PaiementEvent {}
