import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/orders/domain/usecases/create_commande_usecase.dart';
import 'package:marketplacemada/features/orders/domain/usecases/get_commandes_client_usecase.dart';
import 'package:marketplacemada/features/orders/domain/usecases/update_statut_commande_usecase.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_event.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_state.dart';
import 'package:marketplacemada/shared/utils/network_error_helper.dart';

class CommandeBloc extends Bloc<CommandeEvent, CommandeState> {
  final CreateCommandeUseCase createCommandeUseCase;
  final GetCommandesClientUseCase getCommandesClientUseCase;
  final UpdateStatutCommandeUseCase updateStatutCommandeUseCase;

  CommandeBloc({
    required this.createCommandeUseCase,
    required this.getCommandesClientUseCase,
    required this.updateStatutCommandeUseCase,
  }) : super(CommandeInitial()) {
    on<CreateCommande>(_onCreateCommande);
    on<GetCommandesClient>(_onGetCommandesClient);
    on<UpdateStatutCommande>(_onUpdateStatutCommande);
    on<ResetCommande>((event, emit) => emit(CommandeInitial()));
  }

  Future<void> _onCreateCommande(
    CreateCommande event,
    Emitter<CommandeState> emit,
  ) async {
    emit(CommandeLoading());
    try {
      final commande = await createCommandeUseCase(
        idClient: event.idClient,
        idArtisan: event.idArtisan,
        montantTotal: event.montantTotal,
        adresseLivraison: event.adresseLivraison,
        articles: event.articles,
        idPaiement: event.idPaiement,
      );
      emit(CommandeCreated(commande));
    } catch (e) {
      emit(CommandeError(
        mapErrorToMessage(e, 'Erreur lors de la création de la commande.'),
      ));
    }
  }

  Future<void> _onGetCommandesClient(
    GetCommandesClient event,
    Emitter<CommandeState> emit,
  ) async {
    emit(CommandeLoading());
    try {
      final commandes = await getCommandesClientUseCase(event.idClient);
      emit(CommandesLoaded(commandes));
    } catch (e) {
      emit(CommandeError(
        mapErrorToMessage(e, 'Erreur lors du chargement des commandes.'),
      ));
    }
  }

  Future<void> _onUpdateStatutCommande(
    UpdateStatutCommande event,
    Emitter<CommandeState> emit,
  ) async {
    emit(CommandeLoading());
    try {
      final commande = await updateStatutCommandeUseCase(
        event.idCommande,
        event.nouveauStatut,
      );
      emit(CommandeStatusUpdated(commande));
    } catch (e) {
      emit(CommandeError(
        mapErrorToMessage(
            e, 'Erreur lors de la mise à jour du statut.'),
      ));
    }
  }
}
