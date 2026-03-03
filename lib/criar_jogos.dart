import 'package:flutter/material.dart';

class CriarJogosPage extends StatefulWidget {
  const CriarJogosPage({super.key});

  @override
  State<CriarJogosPage> createState() => _CriarJogosPageState();
}

class _CriarJogosPageState extends State<CriarJogosPage> {
  final _esporteController = TextEditingController();
  final _localController = TextEditingController();

  DateTime? _dataHora;

  @override
  void dispose() {
    _esporteController.dispose();
    _localController.dispose();
    super.dispose();
  }

  Future<void> _selecionarDataHora() async {
    final agora = DateTime.now();

    final data = await showDatePicker(
      context: context,
      initialDate: agora,
      firstDate: agora,
      lastDate: DateTime(2100),
    );

    if (data == null) return;

    final hora = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(agora),
    );

    if (hora == null) return;

    setState(() {
      _dataHora = DateTime(
        data.year,
        data.month,
        data.day,
        hora.hour,
        hora.minute,
      );
    });
  }

  void _salvarJogo() {
    if (_esporteController.text.isEmpty ||
        _localController.text.isEmpty ||
        _dataHora == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Preencha todos os campos')));
      return;
    }

    // por enquanto só volta
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Criar novo jogo')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _esporteController,
              decoration: const InputDecoration(
                labelText: 'Esporte',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: _localController,
              decoration: const InputDecoration(
                labelText: 'Local',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: _selecionarDataHora,
              child: Text(
                _dataHora == null
                    ? 'Selecionar data e hora'
                    : 'Data/Hora: ${_dataHora!.day}/${_dataHora!.month} '
                          '${_dataHora!.hour}:${_dataHora!.minute.toString().padLeft(2, '0')}',
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _salvarJogo,
              child: const Text('Salvar jogo'),
            ),
          ],
        ),
      ),
    );
  }
}
