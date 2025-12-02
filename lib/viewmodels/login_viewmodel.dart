import 'package:flutter/foundation.dart';
import '../models/usuario_model.dart';
import '../services/auth_service.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();
  
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  UsuarioModel? _usuarioLogado;
  UsuarioModel? get usuarioLogado => _usuarioLogado;

  // Método usado pelo CadastroViewModel para definir o usuário logado
  void setUsuarioLogado(UsuarioModel user) {
    _usuarioLogado = user;
    notifyListeners();
  }

  Future<bool> login(String email, String senha) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final user = await _authService.login(email, senha);
      
    if (user != null) {
      _usuarioLogado = user;
      _isLoading = false;
      notifyListeners();
      return true; // Login bem-sucedido
    } else {
      _errorMessage = 'E-mail ou senha incorretos.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void logout() {
    _usuarioLogado = null;
    notifyListeners();
  }
}