import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/avis/domain/entities/avis_entity.dart';

abstract class AvisState extends Equatable {
  const AvisState();

  @override
  List<Object?> get props => [];
}

class AvisInitial extends AvisState {}

class AvisLoading extends AvisState {}

class AvisLoaded extends AvisState {
  final List<AvisEntity> avis;
  final bool hasReviewed;

  const AvisLoaded({required this.avis, required this.hasReviewed});

  @override
  List<Object?> get props => [avis, hasReviewed];
}

class AvisAdded extends AvisState {
  final AvisEntity avis;
  const AvisAdded(this.avis);

  @override
  List<Object?> get props => [avis];
}

class AvisError extends AvisState {
  final String message;
  const AvisError(this.message);

  @override
  List<Object?> get props => [message];
}
