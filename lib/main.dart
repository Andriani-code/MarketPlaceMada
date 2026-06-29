import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;

import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/shared/widgets/custom_error_widget.dart';

import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/core/di/injection_container.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_bloc.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_event.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_bloc.dart';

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
/// - Recharger les favoris quand l'utilisateur se connecte
/// - Vider les favoris quand l'utilisateur se déconnecte
class _AuthListener extends StatelessWidget {
  final Widget child;

  const _AuthListener({required this.child});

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
          context.read<FavoriBloc>().add(LoadFavoris(idClient));
          context.read<FavoriBloc>().add(LoadFavorisVendeurs(idClient));
        } else if (state is AuthUnauthenticated) {
          context.read<FavoriBloc>().add(ClearFavoris());
        }
      },
      child: child,
    );
  }
}
