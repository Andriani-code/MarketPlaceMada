import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/paiement/domain/entities/paiement_entity.dart';

abstract class PaiementState extends Equatable {
  const PaiementState();

  @override
  List<Object?> get props => [];
}

class PaiementInitial extends PaiementState {}

class PaiementLoading extends PaiementState {}

class PaiementCreated extends PaiementState {
  final PaiementEntity paiement;

  const PaiementCreated(this.paiement);

  @override
  List<Object?> get props => [paiement];
}

class CompteMobileMoneyLoaded extends PaiementState {
  final CompteMobileMoneyEntity compte;

  const CompteMobileMoneyLoaded(this.compte);

  @override
  List<Object?> get props => [compte];
}

class PreuveSoumise extends PaiementState {
  final PaiementEntity paiement;

  const PreuveSoumise(this.paiement);

  @override
  List<Object?> get props => [paiement];
}

class PaiementsEnAttenteLoaded extends PaiementState {
  final List<PaiementEntityWithCommande> paiements;

  const PaiementsEnAttenteLoaded(this.paiements);

  @override
  List<Object?> get props => [paiements];
}

class PaiementStatusUpdated extends PaiementState {
  final PaiementEntity paiement;

  const PaiementStatusUpdated(this.paiement);

  @override
  List<Object?> get props => [paiement];
}

class PaiementError extends PaiementState {
  final String message;

  const PaiementError(this.message);

  @override
  List<Object?> get props => [message];
}
