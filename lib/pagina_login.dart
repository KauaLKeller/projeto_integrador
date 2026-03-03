import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'pagina_jogos.dart';
import 'pagina_registrar.dart';

class PaginaLogin extends StatefulWidget {
  const PaginaLogin({super.key});

  @override
  State<PaginaLogin> createState() => _PaginaLoginState();
}

class _PaginaLoginState extends State<PaginaLogin> {
  final TextEditingController _usuario = TextEditingController();
  final TextEditingController _senha = TextEditingController();

  String? erro;
  bool carregando = false;

  @override
  void dispose() {
    _usuario.dispose();
    _senha.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() {
      erro = null;
      carregando = true;
    });

    final supabase = Supabase.instance.client;

    final usuarioBanco = await supabase
        .from('jogadores')
        .select()
        .eq('nome', _usuario.text.trim()) // use 'email' se preferir
        .eq('senha', _senha.text.trim())
        .maybeSingle();

    if (usuarioBanco == null) {
      setState(() {
        erro = 'Usuário ou senha inválidos';
        carregando = false;
      });
      return;
    }

    setState(() => carregando = false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const PaginaJogos()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _usuario,
              decoration: const InputDecoration(labelText: 'Usuário'),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _senha,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Senha'),
            ),
            const SizedBox(height: 12),

            if (erro != null)
              Text(erro!, style: const TextStyle(color: Colors.red)),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: carregando ? null : _login,
              child: carregando
                  ? const CircularProgressIndicator()
                  : const Text('Entrar'),
            ),

            TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const PaginaRegistrar()),
                );
              },
              child: const Text('Cadastrar-se'),
            ),
          ],
        ),
      ),
    );
  }
}
