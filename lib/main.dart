import 'package:flutter/material.dart';
import 'package:market_place_mada/config/di/di.dart';
import 'config/routes/app_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  await Supabase.initialize(
    url: 'https://yiugonhfqjisynipcsvx.supabase.co',
    anonKey: 'sb_publishable_hWCzm2xuKgDdCPShAXq-Fg_wjelAPKj',
  );
  await init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}
