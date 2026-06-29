import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';

abstract class CommandeState extends Equatable {
  const CommandeState();

  @override
  List<Object?> get props => [];
}

class CommandeInitial extends CommandeState {}

class CommandeLoading extends CommandeState {}

class CommandeCreated extends CommandeState {
  final CommandeEntity commande;

  const CommandeCreated(this.commande);

  @override
  List<Object?> get props => [commande];
}

class CommandesLoaded extends CommandeState {
  final List<CommandeEntity> commandes;

  const CommandesLoaded(this.commandes);

  @override
  List<Object?> get props => [commandes];
}

class CommandeStatusUpdated extends CommandeState {
  final CommandeEntity commande;

  const CommandeStatusUpdated(this.commande);

  @override
  List<Object?> get props => [commande];
}

class CommandeError extends CommandeState {
  final String message;

  const CommandeError(this.message);

  @override
  List<Object?> get props => [message];
}
