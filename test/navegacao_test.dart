import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/telas/login_tela.dart';
import 'package:flutter_application_1/telas/cadastro_tela.dart';

void main() {
  testWidgets(
    'Deve navegar do login para o cadastro',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: LoginTela(),
        ),
      );

      expect(find.text('Entrar'), findsNWidgets(2));

      await tester.tap(find.text('Criar conta'));

      await tester.pumpAndSettle();

      expect(find.byType(CadastroTela), findsOneWidget);
      expect(find.text('Criar conta'), findsNWidgets(2));
    },
  );
}