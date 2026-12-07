
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../validacoes.dart';
import '../servicos/supabase_cliente.dart';
import 'cadastro_tela.dart';

class LoginTela extends StatefulWidget {
  const LoginTela({super.key});

  @override
  State<LoginTela> createState() => _LoginTelaState();
}

class _LoginTelaState extends State<LoginTela> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _senha = TextEditingController();

  bool _mostrarSenha = false;
  bool _carregando = false;
  String? _erro;

  @override
  void dispose() {
    _email.dispose();
    _senha.dispose();
    super.dispose();
  }

  Future<void> _entrar() async {
    final email = _email.text.trim();
    final senha = _senha.text;

    final erroValidacao = Validacoes.validarLogin(
  email: email,
  senha: senha,
);

if (erroValidacao != null) {
  setState(() {
    _erro = erroValidacao;
  });
  return;
}

    setState(() {
      _carregando = true;
      _erro = null;
    });

    try {
      await supabase.auth.signInWithPassword(
        email: email,
        password: senha,
      );
    } on AuthException {
      if (!mounted) return;

      setState(() {
        _erro =
            'E-mail ou senha incorretos. Confira os dados e tente de novo.';
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _erro =
            'Não foi possível conectar. Verifique a internet e tente de novo.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _carregando = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda do barbeiro'),
      ),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),

            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Entrar',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),

                  const SizedBox(height: 24),

                  TextField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],

                    decoration: const InputDecoration(
                      labelText: 'E-mail',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextField(
                    controller: _senha,
                    obscureText: !_mostrarSenha,
                    autofillHints: const [AutofillHints.password],

                    decoration: InputDecoration(
                      labelText: 'Senha',
                      border: const OutlineInputBorder(),

                      suffixIcon: TextButton(
                        onPressed: () {
                          setState(() {
                            _mostrarSenha = !_mostrarSenha;
                          });
                        },

                        child: Text(
                          _mostrarSenha ? 'Ocultar' : 'Mostrar',
                        ),
                      ),
                    ),
                  ),

                  if (_erro != null) ...[
                    const SizedBox(height: 12),

                    Semantics(
                      liveRegion: true,

                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.error,
                            color: Color(0xFFB00020),
                          ),

                          const SizedBox(width: 8),

                          Expanded(
                            child: Text(
                              _erro!,
                              style: const TextStyle(
                                color: Color(0xFFB00020),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  const SizedBox(height: 24),

                  FilledButton(
                    onPressed: _carregando ? null : _entrar,

                    child: _carregando
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          )
                        : const Text('Entrar'),
                  ),

                  const SizedBox(height: 8),

                  TextButton(
                    onPressed: _carregando
                        ? null
                        : () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => CadastroTela(),
                              ),
                            );
                          },

                    child: const Text('Criar conta'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
