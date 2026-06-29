import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/panier/domain/entities/panier_entity.dart';

abstract class PanierState extends Equatable {
  const PanierState();

  @override
  List<Object?> get props => [];
}

class PanierInitial extends PanierState {}

class PanierLoading extends PanierState {}

class PanierLoaded extends PanierState {
  final List<PanierEntity> panier;
  final double? total;

  const PanierLoaded({
    required this.panier,
    this.total,
  });

  @override
  List<Object?> get props => [panier, total];
}

class PanierError extends PanierState {
  final String message;

  const PanierError(this.message);

  @override
  List<Object?> get props => [message];
}
