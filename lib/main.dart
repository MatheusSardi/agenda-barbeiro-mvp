import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'servicos/supabase_cliente.dart';
import 'telas/home_tela.dart';
import 'telas/login_tela.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

 await Supabase.initialize(
  url: 'https://jteknjllqqgkbbvwqmdt.supabase.co',
  anonKey: 'sb_publishable_Kpywb5nWi0gFuwqURg-JSQ_kxrG_8dS',
);

  runApp(const AgendaBarbeiroApp());
}

class AgendaBarbeiroApp extends StatelessWidget {
  const AgendaBarbeiroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agenda do barbeiro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1F5FAD),
          primary: const Color(0xFF1F5FAD),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1F5FAD),
          foregroundColor: Colors.white,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size(48, 48),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            minimumSize: const Size(48, 48),
          ),
        ),
      ),
      home: StreamBuilder<AuthState>(
        stream: supabase.auth.onAuthStateChange,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Scaffold(
              body: Center(
                child: Text('Não foi possível verificar a autenticação.'),
              ),
            );
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (supabase.auth.currentSession == null) {
            return LoginTela();
          }

          return HomeTela();
        },
      ),
    );
  }
}