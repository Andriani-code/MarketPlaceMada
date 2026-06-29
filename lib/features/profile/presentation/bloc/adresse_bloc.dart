import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/profile/domain/usecases/get_adresses_usecase.dart';
import 'package:marketplacemada/features/profile/presentation/bloc/adresse_event.dart';
import 'package:marketplacemada/features/profile/presentation/bloc/adresse_state.dart';
import 'package:marketplacemada/shared/utils/network_error_helper.dart';

class AdresseBloc extends Bloc<AdresseEvent, AdresseState> {
  final GetAdressesUseCase getAdressesUseCase;

  AdresseBloc({required this.getAdressesUseCase}) : super(AdresseInitial()) {
    on<LoadAdresses>(_onLoadAdresses);
  }

  Future<void> _onLoadAdresses(
    LoadAdresses event,
    Emitter<AdresseState> emit,
  ) async {
    emit(AdresseLoading());
    try {
      final adresses = await getAdressesUseCase(event.idClient);
      emit(AdressesLoaded(adresses));
    } catch (e) {
      emit(AdresseError(
        mapErrorToMessage(e, 'Erreur lors du chargement des adresses.'),
      ));
    }
  }
}
