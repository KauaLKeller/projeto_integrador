import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PaginaRegistrar extends StatefulWidget {
  const PaginaRegistrar({super.key});

  @override
  State<PaginaRegistrar> createState() => _PaginaRegistrarState();
}

class _PaginaRegistrarState extends State<PaginaRegistrar> {
  final _username = TextEditingController();
  final _email = TextEditingController();
  final _senha = TextEditingController();
  final _confirmar = TextEditingController();

  String? erro;
  bool carregando = false;

  @override
  void dispose() {
    _username.dispose();
    _email.dispose();
    _senha.dispose();
    _confirmar.dispose();
    super.dispose();
  }

  Future<void> _registrar() async {
    setState(() {
      erro = null;
      carregando = true;
    });
    final supabase = Supabase.instance.client;

    await supabase.from('jogadores').insert({
      'nome': _username.text.trim(),
      'email': _email.text.trim(),
      'senha': _senha.text.trim(),
    });
    Navigator.of(context).pushNamed('/');
    setState(() => carregando = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registrar Conta')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _username,
              decoration: const InputDecoration(labelText: 'Usuário'),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _email,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _senha,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Senha'),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _confirmar,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Confirmar senha'),
            ),
            const SizedBox(height: 16),

            if (erro != null)
              Text(erro!, style: const TextStyle(color: Colors.red)),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: carregando ? null : _registrar,
              child: carregando
                  ? const CircularProgressIndicator()
                  : const Text('Registrar'),
            ),
          ],
        ),
      ),
    );
  }
}
