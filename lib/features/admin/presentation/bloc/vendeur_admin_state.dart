import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/admin/domain/entities/vendeur_en_attente.dart';

abstract class VendeurAdminState extends Equatable {
  const VendeurAdminState();

  @override
  List<Object?> get props => [];
}

class VendeurAdminInitial extends VendeurAdminState {
  const VendeurAdminInitial();
}

class VendeurAdminLoading extends VendeurAdminState {
  const VendeurAdminLoading();
}

class VendeursLoaded extends VendeurAdminState {
  final List<VendeurEnAttente> vendeurs;

  const VendeursLoaded(this.vendeurs);

  @override
  List<Object?> get props => [vendeurs];
}

class VendeurAdminActionSuccess extends VendeurAdminState {
  final String message;

  const VendeurAdminActionSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class VendeurAdminError extends VendeurAdminState {
  final String message;

  const VendeurAdminError(this.message);

  @override
  List<Object?> get props => [message];
}
