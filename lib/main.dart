import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'pagina_login.dart';
import 'pagina_registrar.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // 🔴 OBRIGATÓRIO

  await Supabase.initialize(
    url: 'https://lkfscjsnunyvumzznsva.supabase.co',
    anonKey: 'sb_publishable_gF2M2r5JAhawl-OLaVqtEg_VzjC2atl',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App de Login',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => const PaginaLogin());

          case '/registrar':
            return MaterialPageRoute(builder: (_) => const PaginaRegistrar());

          default:
            return MaterialPageRoute(
              builder: (_) => const Scaffold(
                body: Center(child: Text('Rota não encontrada')),
              ),
            );
        }
      },
    );
  }
}
