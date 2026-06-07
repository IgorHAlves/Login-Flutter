class Usuario {
  int id = 0;
  String login;
  String senha;
  String email;

  Usuario({required this.id, required this.login, required this.senha, required this.email});

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(id: map["id"], login: map["login"], senha: map["senha"], email: map["email"]);
  }
}

