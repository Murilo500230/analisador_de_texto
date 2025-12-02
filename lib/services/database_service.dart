import '../models/usuario_model.dart';

class DatabaseService {
  static final List<UsuarioModel> _usuariosFake = [];

  // SIMULA o banco de dados em memória
  Future<int> insertUsuario(UsuarioModel usuario) async {
    await Future.delayed(Duration(milliseconds: 500)); // Simula delay
    _usuariosFake.add(usuario);
    print('✅ Usuário cadastrado (FAKE): ${usuario.email}');
    return _usuariosFake.length; // Retorna ID fake
  }

  Future<UsuarioModel?> getUsuarioByEmail(String email) async {
    await Future.delayed(Duration(milliseconds: 300)); // Simula delay
    final usuario = _usuariosFake.firstWhere(
      (user) => user.email == email,
      orElse: () => UsuarioModel(
        nomeCompleto: '',
        cpf: '',
        dataNascimento: '',
        email: '',
        senhaHash: '',
      ),
    );
    return usuario.email.isNotEmpty ? usuario : null;
  }
}