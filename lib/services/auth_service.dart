import 'dart:convert';
import 'package:crypto/crypto.dart';
import '../models/usuario_model.dart';
import 'database_service.dart';

class AuthService {
  final DatabaseService _dbService = DatabaseService();

  // Função utilitária para gerar o hash SHA-256 da senha
  String _generateHash(String senha) {
    final bytes = utf8.encode(senha);
    return sha256.convert(bytes).toString();
  }

  // --- CADASTRO ---
  Future<UsuarioModel?> cadastrarUsuario(
      String nomeCompleto, String cpf, String dataNascimento, String email, String senha) async {
    
    // 1. Verifica se o usuário já existe no BD
    final existingUser = await _dbService.getUsuarioByEmail(email);
    if (existingUser != null) {
      throw Exception("Usuário com este e-mail já cadastrado.");
    }
    
    // 2. Cria o hash da senha
    final senhaHash = _generateHash(senha);

    // 3. Cria o modelo de usuário
    final novoUsuario = UsuarioModel(
      nomeCompleto: nomeCompleto,
      cpf: cpf,
      dataNascimento: dataNascimento,
      email: email,
      senhaHash: senhaHash,
    );

    // 4. Insere no banco de dados e obtém o ID
    final id = await _dbService.insertUsuario(novoUsuario);
    
    // 5. Retorna o usuário com o ID gerado
    return novoUsuario.copyWith(id: id);
  }

  // --- LOGIN ---
  Future<UsuarioModel?> login(String email, String senha) async {
    // 1. Consulta o usuário no banco de dados
    final usuarioDB = await _dbService.getUsuarioByEmail(email);

    if (usuarioDB == null) {
      return null; // Usuário não encontrado
    }

    // 2. Gera o hash da senha fornecida
    final senhaFornecidaHash = _generateHash(senha);

    // 3. Compara o hash gerado com o hash salvo no banco
    if (senhaFornecidaHash == usuarioDB.senhaHash) {
      return usuarioDB; // Login bem-sucedido
    } else {
      return null; // Senha incorreta
    }
  }
}