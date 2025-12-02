import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/analise_model.dart';
import '../viewmodels/analise_viewmodel.dart';

class TelaResultados extends StatelessWidget {
  const TelaResultados({super.key});

  @override
  Widget build(BuildContext context) {
    final resultado = Provider.of<AnaliseViewModel>(context).resultado;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultados da Análise'),
        backgroundColor: Colors.blueGrey.shade700,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: _buildResultsCard(resultado, context), // ← CONTEXT PASSADO
        ),
      ),
    );
  }

  Widget _buildResultsCard(AnaliseModel? resultado, BuildContext context) { // ← CONTEXT RECEBIDO
    if (resultado == null) {
      return const Text('Nenhum resultado disponível.');
    }

    Widget buildResultRow(String label, int value) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            Text(value.toString(), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
          ],
        ),
      );
    }

    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Detalhes da Análise',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blueGrey),
            ),
            const Divider(height: 25, thickness: 2),
            buildResultRow('Total de Caracteres:', resultado.caracteres),
            buildResultRow('Total de Palavras:', resultado.palavras),
            buildResultRow('Total de Frases:', resultado.frases),
            buildResultRow('Total de Vogais:', resultado.vogais),
            buildResultRow('Total de Consoantes:', resultado.consoantes),
            const SizedBox(height: 10),
            Center(
              child: ElevatedButton.icon(
                onPressed: () => Navigator.of(context).pop(), // ← AGORA FUNCIONA
                icon: const Icon(Icons.arrow_back),
                label: const Text('Voltar à Análise'),
              ),
            )
          ],
        ),
      ),
    );
  }
}