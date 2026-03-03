import 'package:flutter/material.dart';
import 'criar_jogos.dart';

class PaginaJogos extends StatelessWidget {
  const PaginaJogos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jogos')),
      body: const Center(child: Text('Aqui aparecerão os jogos criados')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CriarJogosPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
