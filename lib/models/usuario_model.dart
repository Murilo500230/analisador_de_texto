class UsuarioModel {
  final int? id;
  final String nomeCompleto;
  final String cpf;
  final String dataNascimento;
  final String email;
  final String senhaHash; // Armazenamos o HASH da senha, não o texto puro.

  UsuarioModel({
    this.id,
    required this.nomeCompleto,
    required this.cpf,
    required this.dataNascimento,
    required this.email,
    required this.senhaHash,
  });

  // Converte um UsuarioModel em um Map, para uso no Banco de Dados
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nomeCompleto': nomeCompleto,
      'cpf': cpf,
      'dataNascimento': dataNascimento,
      'email': email,
      'senhaHash': senhaHash,
    };
  }

  // Cria um UsuarioModel a partir de um Map (lido do Banco de Dados)
  factory UsuarioModel.fromMap(Map<String, dynamic> map) {
    return UsuarioModel(
      id: map['id'],
      nomeCompleto: map['nomeCompleto'],
      cpf: map['cpf'],
      dataNascimento: map['dataNascimento'],
      email: map['email'],
      senhaHash: map['senhaHash'],
    );
  }

  // Cria um clone do usuário, útil para atualizações
  UsuarioModel copyWith({int? id}) {
    return UsuarioModel(
      id: id ?? this.id,
      nomeCompleto: nomeCompleto,
      cpf: cpf,
      dataNascimento: dataNascimento,
      email: email,
      senhaHash: senhaHash,
    );
  }
}