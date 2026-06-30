import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;

import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/shared/widgets/custom_error_widget.dart';

import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/core/di/injection_container.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_event.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_bloc.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_event.dart';
import 'package:marketplacemada/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:marketplacemada/features/notifications/presentation/bloc/notification_event.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_bloc.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_event.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_bloc.dart';
import 'package:marketplacemada/features/categories/presentation/bloc/categorie_bloc.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_bloc.dart';
import 'package:marketplacemada/features/paiement/presentation/bloc/paiement_bloc.dart';
import 'package:marketplacemada/features/profile/presentation/bloc/adresse_bloc.dart';

import 'package:marketplacemada/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_bloc.dart';
import 'package:marketplacemada/features/avis/presentation/bloc/avis_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://yiugonhfqjisynipcsvx.supabase.co',
    publishableKey: 'sb_publishable_hWCzm2xuKgDdCPShAXq-Fg_wjelAPKj',
  );

  await initDependencies();

  bool hasShownError = false;

  ErrorWidget.builder = (FlutterErrorDetails details) {
    if (!hasShownError) {
      hasShownError = true;
      Future.delayed(Duration(seconds: 5), () {
        hasShownError = false;
      });
      return CustomErrorWidget(errorDetails: details);
    }
    return SizedBox.shrink();
  };

  Future.wait([
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]),
  ]).then((value) {
    runApp(MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => sl<AuthBloc>()),
        BlocProvider<FavoriBloc>(create: (_) => sl<FavoriBloc>()),
        BlocProvider<PanierBloc>(create: (_) => sl<PanierBloc>()),
        BlocProvider<ProduitBloc>(create: (_) => sl<ProduitBloc>()),
        BlocProvider<CategorieBloc>(create: (_) => sl<CategorieBloc>()),
        BlocProvider<CommandeBloc>(create: (_) => sl<CommandeBloc>()),
        BlocProvider<PaiementBloc>(create: (_) => sl<PaiementBloc>()),
        BlocProvider<AdresseBloc>(create: (_) => sl<AdresseBloc>()),
        BlocProvider<NotificationBloc>(create: (_) => sl<NotificationBloc>()),
        BlocProvider<VendeurBloc>(create: (_) => sl<VendeurBloc>()),
        BlocProvider<AvisBloc>(create: (_) => sl<AvisBloc>()),
      ],
      child: _AuthListener(
        child: Sizer(
          builder: (context, orientation, screenType) {
            return MaterialApp.router(
              title: 'marketplacemada',
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: ThemeMode.light,
              routerConfig: AppRoutes.router,
              builder: (context, child) {
                return MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: TextScaler.linear(1.0)),
                  child: child!,
                );
              },
              debugShowCheckedModeBanner: false,
            );
          },
        ),
      ),
    );
  }
}

/// Écoute les changements d'état d'authentification pour :
/// - Vérifier la session au démarrage de l'app
/// - Recharger les favoris et le panier à la connexion
/// - Vider les favoris et le panier à la déconnexion
class _AuthListener extends StatefulWidget {
  final Widget child;

  const _AuthListener({required this.child});

  @override
  State<_AuthListener> createState() => _AuthListenerState();
}

class _AuthListenerState extends State<_AuthListener> {
  StreamSubscription<dynamic>? _supabaseAuthSubscription;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<AuthBloc>().add(CheckAuthEvent());
      }
    });

    _supabaseAuthSubscription =
        Supabase.instance.client.auth.onAuthStateChange.listen((data) {
      if (!mounted) return;

      switch (data.event) {
        case AuthChangeEvent.signedIn:
        case AuthChangeEvent.tokenRefreshed:
        case AuthChangeEvent.userUpdated:
          context.read<AuthBloc>().add(SyncAuthSessionEvent());
        case AuthChangeEvent.signedOut:
          context.read<AuthBloc>().add(SyncAuthSessionEvent());
        default:
          break;
      }
    });
  }

  @override
  void dispose() {
    _supabaseAuthSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (previous, current) {
        // Réagir uniquement aux changements d'authentification
        return (previous is! AuthAuthenticated && current is AuthAuthenticated) ||
            (previous is AuthAuthenticated && current is AuthUnauthenticated);
      },
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          final idClient = state.user.id;
          // Charger les favoris
          context.read<FavoriBloc>().add(LoadFavoris(idClient));
          context.read<FavoriBloc>().add(LoadFavorisVendeurs(idClient));
          // Charger les notifications
          context.read<NotificationBloc>().add(LoadNotifications(idClient));
          // Charger le panier
          context.read<PanierBloc>().add(LoadPanier(idClient));
        }
      },
      child: widget.child,
    );
  }
}
