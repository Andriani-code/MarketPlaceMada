import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/shared/widgets/custom_error_widget.dart';

import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/core/di/injection_container.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_bloc.dart';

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
      ],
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
    );
  }
}
