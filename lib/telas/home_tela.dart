import 'package:flutter/material.dart';

import '../servicos/supabase_cliente.dart';

class HomeTela extends StatelessWidget {
  const HomeTela({super.key});

  @override
  Widget build(BuildContext context) {
    final email = supabase.auth.currentUser?.email ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda do barbeiro'),
        actions: [
          TextButton(
            onPressed: () async {
              await supabase.auth.signOut();
            },
            child: const Text('Sair'),
          ),
        ],
      ),
      body: Center(
        child: Text(
          'Login feito com sucesso!\n$email',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}