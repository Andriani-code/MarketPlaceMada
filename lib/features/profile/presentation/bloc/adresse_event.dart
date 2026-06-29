import 'package:equatable/equatable.dart';

abstract class AdresseEvent extends Equatable {
  const AdresseEvent();

  @override
  List<Object?> get props => [];
}

class LoadAdresses extends AdresseEvent {
  final String idClient;

  const LoadAdresses(this.idClient);

  @override
  List<Object?> get props => [idClient];
}
