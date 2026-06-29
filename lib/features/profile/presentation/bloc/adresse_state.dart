import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/profile/domain/entities/adresse_entity.dart';

abstract class AdresseState extends Equatable {
  const AdresseState();

  @override
  List<Object?> get props => [];
}

class AdresseInitial extends AdresseState {}

class AdresseLoading extends AdresseState {}

class AdressesLoaded extends AdresseState {
  final List<AdresseEntity> adresses;

  const AdressesLoaded(this.adresses);

  @override
  List<Object?> get props => [adresses];
}

class AdresseError extends AdresseState {
  final String message;

  const AdresseError(this.message);

  @override
  List<Object?> get props => [message];
}
