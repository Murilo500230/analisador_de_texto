import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/analise_viewmodel.dart';
import 'tela_resultados.dart'; // Importa a nova tela

class TelaAnalise extends StatelessWidget {
  const TelaAnalise({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<AnaliseViewModel>(context);
    
    // Se a análise estiver pronta, navega para a Tela de Resultados
    if (viewModel.resultado != null) {
      // Usamos push para que o usuário possa voltar para esta tela (a principal)
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const TelaResultados()),
        ).then((_) {
          // Limpa o resultado no VM ao retornar da TelaResultados
          viewModel.limparResultado(); 
        });
      });
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // Campo de texto para análise
          TextField(
            onChanged: viewModel.setTexto, 
            maxLines: 8,
            decoration: const InputDecoration(
              labelText: 'Insira o texto para análise aqui...',
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 20),

          // Botão para Analisar
          viewModel.isLoading
              ? const Center(child: CircularProgressIndicator())
              : ElevatedButton.icon(
                  onPressed: viewModel.analisar, 
                  icon: const Icon(Icons.calculate),
                  label: const Text('Analisar Texto'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey.shade700,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
          
          const SizedBox(height: 30),
          const Text('O resultado será exibido em uma nova tela.', 
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          )
        ],
      ),
    );
  }
}