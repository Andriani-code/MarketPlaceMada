import 'package:equatable/equatable.dart';

abstract class VendeurAdminEvent extends Equatable {
  const VendeurAdminEvent();

  @override
  List<Object?> get props => [];
}

class LoadVendeursEnAttente extends VendeurAdminEvent {
  const LoadVendeursEnAttente();
}

class ValiderVendeur extends VendeurAdminEvent {
  final String idVendeur;

  const ValiderVendeur(this.idVendeur);

  @override
  List<Object?> get props => [idVendeur];
}

class RejeterVendeur extends VendeurAdminEvent {
  final String idVendeur;

  const RejeterVendeur(this.idVendeur);

  @override
  List<Object?> get props => [idVendeur];
}
