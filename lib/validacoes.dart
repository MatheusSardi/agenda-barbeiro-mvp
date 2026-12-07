class Validacoes {
  static String? validarLogin({
    required String email,
    required String senha,
  }) {
    if (email.trim().isEmpty || senha.isEmpty) {
      return 'Preencha o e-mail e a senha para entrar.';
    }

    return null;
  }

  static String? validarCadastro({
    required String nome,
    required String telefone,
    required String email,
    required String senha,
  }) {
    if (nome.trim().isEmpty ||
        telefone.trim().isEmpty ||
        email.trim().isEmpty ||
        senha.isEmpty) {
      return 'Preencha todos os campos para criar a conta.';
    }

    if (senha.length < 6) {
      return 'A senha precisa ter pelo menos 6 caracteres.';
    }

    return null;
  }
}