import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../models/usuario_model.dart';
import '../services/auth_service.dart';
import '../viewmodels/login_viewmodel.dart';

class CadastroViewModel with ChangeNotifier {
  final AuthService _authService = AuthService();
  UsuarioModel? _usuarioCadastrado;
  bool _isLoading = false;
  String? _errorMessage;

  // Estado dos campos
  String _senha = '';

  // Regras de validação de senha
  bool _temMaiuscula = false;
  bool _temMinuscula = false;
  bool _temNumero = false;
  bool _temEspecial = false;
  
  // Getters para a View
  UsuarioModel? get usuarioCadastrado => _usuarioCadastrado;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  bool get temMaiuscula => _temMaiuscula;
  bool get temMinuscula => _temMinuscula;
  bool get temNumero => _temNumero;
  bool get temEspecial => _temEspecial;
  bool get senhaValidaGeral => _temMaiuscula && _temMinuscula && _temNumero && _temEspecial && _senha.length >= 8;
  
  // NOVO GETTER para acessar o tamanho da senha
  int get senhaLength => _senha.length;

  // Validação do campo Nome Completo (nome e sobrenome)
  String? validarNomeCompleto(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nome Completo é obrigatório.';
    }
    final partes = value.trim().split(' ');
    if (partes.length < 2 || partes.any((p) => p.isEmpty)) {
      return 'Deve conter nome e sobrenome.';
    }
    return null;
  }

  // Validação de Email (formato)
  String? validarEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'E-mail é obrigatório.';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'E-mail inválido.';
    }
    return null;
  }

  // Validação de Senha (conferência) - CORRIGIDO
  String? validarConfirmaSenha(String? value, String senhaOriginal) {
    if (value == null || value.isEmpty) {
      return 'Confirmação de Senha é obrigatória.';
    }
    if (value != senhaOriginal) {
      return 'As senhas não são idênticas.';
    }
    return null;
  }
  
  // Verifica o cumprimento das regras de senha em tempo real
  void checarRegrasDeSenha(String senha) {
    _senha = senha;
    _temMaiuscula = senha.contains(RegExp(r'[A-Z]'));
    _temMinuscula = senha.contains(RegExp(r'[a-z]'));
    _temNumero = senha.contains(RegExp(r'[0-9]'));
    _temEspecial = senha.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    notifyListeners();
  }

  // Validação geral do campo Senha
  String? validarSenha(String? value) {
    if (value == null || value.isEmpty) {
      return 'Senha é obrigatória.';
    }
    if (!_temMaiuscula || !_temMinuscula || !_temNumero || !_temEspecial || value.length < 8) {
      return 'A senha não atende a todos os requisitos.';
    }
    return null;
  }

  // Validação simples de campos obrigatórios (CPF e Data de Nascimento)
  String? validarCampoObrigatorio(String? value, String campo) {
    if (value == null || value.isEmpty) {
      return '$campo é obrigatório.';
    }
    return null;
  }

  // Lógica principal de cadastro
  Future<void> cadastrar({
  required String nomeCompleto,
  required String cpf,
  required String dataNascimento,
  required String email,
  required String senha,
  required LoginViewModel loginViewModel,
}) async {
  // PROTEÇÃO CONTRA LOOP - ADICIONAR ESTA LINHA
  if (_isLoading) return;
  
  _isLoading = true;
  _errorMessage = null;
  notifyListeners();

  try {
    final newUser = await _authService.cadastrarUsuario(
        nomeCompleto, cpf, dataNascimento, email, senha);

    _usuarioCadastrado = newUser;

    if (newUser != null) {
      loginViewModel.setUsuarioLogado(newUser);
    }
    
  } catch (e) {
    String error = e.toString();
    if (error.contains('email already in use')) {
      _errorMessage = 'Este e-mail já está cadastrado.';
    } else if (error.contains('weak password')) {
      _errorMessage = 'Senha muito fraca. Use uma senha mais forte.';
    } else {
      _errorMessage = 'Erro no cadastro: ${error.replaceFirst('Exception: ', '')}';
    }
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}
}