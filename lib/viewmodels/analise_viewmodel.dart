import 'package:flutter/foundation.dart'; // Import padrão do Flutter
import '../models/analise_model.dart';
import '../services/analise_service.dart';

class AnaliseViewModel extends ChangeNotifier {
  final AnaliseService _analiseService = AnaliseService();
  
  AnaliseModel? _resultado;
  bool _isLoading = false;
  String _textoAtual = '';

  AnaliseModel? get resultado => _resultado;
  bool get isLoading => _isLoading;
  String get textoAtual => _textoAtual;

  void setTexto(String novoTexto) {
    _textoAtual = novoTexto;
    // O notifyListeners() não é chamado aqui para evitar rebuilds excessivos no View.
  }

  // NOVO MÉTODO: Limpa o resultado quando o usuário retorna da TelaResultados
  void limparResultado() {
    _resultado = null;
    notifyListeners();
  }

  // MÉTODO ATUALIZADO (Substitui o seu método 'analisar' anterior)
  Future<void> analisar() async {
    if (_textoAtual.trim().isEmpty) {
      _resultado = null;
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();

    // A tela TelaAnalise está esperando que _resultado seja != null
    _resultado = await _analiseService.analisarTexto(_textoAtual);
    
    _isLoading = false;
    notifyListeners();
  }
}