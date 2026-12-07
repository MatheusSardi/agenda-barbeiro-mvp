import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/validacoes.dart';

void main() {
  group('Testes de validação de login', () {
    test('Deve rejeitar campos vazios', () {
      final resultado = Validacoes.validarLogin(
        email: '',
        senha: '',
      );

      expect(
        resultado,
        'Preencha o e-mail e a senha para entrar.',
      );
    });

    test('Deve aceitar dados preenchidos', () {
      final resultado = Validacoes.validarLogin(
        email: 'cliente@email.com',
        senha: '123456',
      );

      expect(resultado, isNull);
    });
  });

  group('Testes de validação de cadastro', () {
    test('Deve rejeitar campos vazios', () {
      final resultado = Validacoes.validarCadastro(
        nome: '',
        telefone: '',
        email: '',
        senha: '',
      );

      expect(
        resultado,
        'Preencha todos os campos para criar a conta.',
      );
    });

    test('Deve rejeitar senha com menos de 6 caracteres', () {
      final resultado = Validacoes.validarCadastro(
        nome: 'Cliente Teste',
        telefone: '18999999999',
        email: 'cliente@email.com',
        senha: '12345',
      );

      expect(
        resultado,
        'A senha precisa ter pelo menos 6 caracteres.',
      );
    });

    test('Deve aceitar cadastro com dados válidos', () {
      final resultado = Validacoes.validarCadastro(
        nome: 'Cliente Teste',
        telefone: '18999999999',
        email: 'cliente@email.com',
        senha: '123456',
      );

      expect(resultado, isNull);
    });
  });
}