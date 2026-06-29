import 'package:equatable/equatable.dart';

abstract class CommandeEvent extends Equatable {
  const CommandeEvent();

  @override
  List<Object?> get props => [];
}

class CreateCommande extends CommandeEvent {
  final String idClient;
  final String? idArtisan;
  final double montantTotal;
  final String adresseLivraison;
  final List<Map<String, dynamic>> articles;
  final int? idPaiement;

  const CreateCommande({
    required this.idClient,
    this.idArtisan,
    required this.montantTotal,
    required this.adresseLivraison,
    required this.articles,
    this.idPaiement,
  });

  @override
  List<Object?> get props =>
      [idClient, idArtisan, montantTotal, adresseLivraison, articles, idPaiement];
}

class GetCommandesClient extends CommandeEvent {
  final String idClient;

  const GetCommandesClient(this.idClient);

  @override
  List<Object?> get props => [idClient];
}

class UpdateStatutCommande extends CommandeEvent {
  final int idCommande;
  final String nouveauStatut;

  const UpdateStatutCommande(this.idCommande, this.nouveauStatut);

  @override
  List<Object?> get props => [idCommande, nouveauStatut];
}

class ResetCommande extends CommandeEvent {}
