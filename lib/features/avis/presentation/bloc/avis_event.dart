import 'package:equatable/equatable.dart';

abstract class AvisEvent extends Equatable {
  const AvisEvent();

  @override
  List<Object?> get props => [];
}

class LoadAvis extends AvisEvent {
  final int idProduit;
  const LoadAvis(this.idProduit);

  @override
  List<Object?> get props => [idProduit];
}

class AddAvis extends AvisEvent {
  final int note;
  final String? commentaire;
  final String idClient;
  final int idProduit;

  const AddAvis({
    required this.note,
    this.commentaire,
    required this.idClient,
    required this.idProduit,
  });

  @override
  List<Object?> get props => [note, commentaire, idClient, idProduit];
}

class CheckClientReview extends AvisEvent {
  final int idProduit;
  final String idClient;

  const CheckClientReview(this.idProduit, this.idClient);

  @override
  List<Object?> get props => [idProduit, idClient];
}
