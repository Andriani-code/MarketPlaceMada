import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/auth/domain/usecases/login_usecase.dart';
import 'package:marketplacemada/features/auth/domain/usecases/signup_usecase.dart';
import 'package:marketplacemada/features/auth/domain/usecases/logout_usecase.dart';
import 'package:marketplacemada/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_event.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/shared/utils/network_error_helper.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final SignupUseCase signupUseCase;
  final LogoutUseCase logoutUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;

  AuthBloc({
    required this.loginUseCase,
    required this.signupUseCase,
    required this.logoutUseCase,
    required this.getCurrentUserUseCase,
  }) : super(AuthInitial()) {
    on<LoginEvent>(_onLogin);
    on<SignupEvent>(_onSignup);
    on<LogoutEvent>(_onLogout);
    on<CheckAuthEvent>(_onCheckAuth);
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await loginUseCase(
        email: event.email,
        password: event.password,
      );
      emit(AuthAuthenticated(user));
    } catch (e) {
      emit(AuthError(mapErrorToMessage(e, 'Identifiants incorrects. Veuillez réessayer.')));
    }
  }

  Future<void> _onSignup(SignupEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await signupUseCase(
        email: event.email,
        password: event.password,
        nom: event.nom,
        prenom: event.prenom,
        role: event.role,
        telephone: event.telephone,
        adresse: event.adresse,
        nomBoutique: event.nomBoutique,
        description: event.description,
      );
      emit(AuthAuthenticated(user));
    } catch (e) {
      emit(AuthError(mapErrorToMessage(e, "Échec de l'inscription. Veuillez réessayer.")));
    }
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await logoutUseCase();
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(mapErrorToMessage(e, 'Erreur lors de la déconnexion.')));
    }
  }

  Future<void> _onCheckAuth(
      CheckAuthEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await getCurrentUserUseCase();
      if (user != null) {
        emit(AuthAuthenticated(user));
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (e) {
      emit(AuthUnauthenticated());
    }
  }
}
