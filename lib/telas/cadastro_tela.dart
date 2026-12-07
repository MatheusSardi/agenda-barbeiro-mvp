import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../validacoes.dart';
import '../servicos/supabase_cliente.dart';

class CadastroTela extends StatefulWidget {
  const CadastroTela({super.key});

  @override
  State<CadastroTela> createState() => _CadastroTelaState();
}

class _CadastroTelaState extends State<CadastroTela> {
  final _nome = TextEditingController();
  final _telefone = TextEditingController();
  final _email = TextEditingController();
  final _senha = TextEditingController();
  bool _mostrarSenha = false;
  bool _carregando = false;
  String? _erro;

  @override
  void dispose() {
    _nome.dispose();
    _telefone.dispose();
    _email.dispose();
    _senha.dispose();
    super.dispose();
  }

  Future<void> _cadastrar() async {
    final nome = _nome.text.trim();
    final telefone = _telefone.text.trim();
    final email = _email.text.trim();
    final senha = _senha.text;

    final erroValidacao = Validacoes.validarCadastro(
  nome: nome,
  telefone: telefone,
  email: email,
  senha: senha,
);

if (erroValidacao != null) {
  setState(() => _erro = erroValidacao);
  return;
}

    setState(() {
      _carregando = true;
      _erro = null;
    });

    try {
      final res = await supabase.auth.signUp(email: email, password: senha);
      final usuario = res.user;

      if (usuario == null || res.session == null) {
        setState(() => _erro =
            'Conta criada, mas é preciso confirmar o e-mail. Veja sua caixa de entrada.');
        return;
      }

      await supabase.from('perfis').insert({
        'id': usuario.id,
        'nome': nome,
        'telefone': telefone,
        'tipo': 'cliente',
      });

      if (mounted) Navigator.of(context).popUntil((rota) => rota.isFirst);
    } on AuthException catch (e) {
      debugPrint('Erro de cadastro: ${e.message} (${e.statusCode})');
      await supabase.auth.signOut();
      setState(() => _erro = e.code == '23505'
      ? 'Esse telefone já está cadastrado. Use outro número.'
      : 'Não foi possível salvar seus dados: ${e.message}');
    } on PostgrestException catch (e) {
      await supabase.auth.signOut();
      setState(() => _erro = e.code == '23505'
          ? 'Esse telefone já está cadastrado. Use outro número.'
          : 'Não foi possível salvar seus dados. Tente de novo.');
    } catch (_) {
      setState(() => _erro =
          'Não foi possível conectar. Verifique a internet e tente de novo.');
    } finally {
      if (mounted) setState(() => _carregando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Criar conta')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _nome,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Nome',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _telefone,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Telefone com DDD',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'E-mail',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _senha,
                    obscureText: !_mostrarSenha,
                    decoration: InputDecoration(
                      labelText: 'Senha (mínimo 6 caracteres)',
                      border: const OutlineInputBorder(),
                      suffixIcon: TextButton(
                        onPressed: () =>
                            setState(() => _mostrarSenha = !_mostrarSenha),
                        child: Text(_mostrarSenha ? 'Ocultar' : 'Mostrar'),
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
                          const Icon(Icons.error, color: Color(0xFFB00020)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _erro!,
                              style: const TextStyle(color: Color(0xFFB00020)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: _carregando ? null : _cadastrar,
                    child: _carregando
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Criar conta'),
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