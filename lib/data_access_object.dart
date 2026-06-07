import "package:login/usuario.dart";
import "package:sqflite/sqflite.dart" as sql;

class DataAccessObject {
  //função que cria tabela na primeira função do app
  static Future<void> criarTabelas(sql.Database database) async {
    await database.execute(""" 
      CREATE TABLE usuarios(
      id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
      login TEXT NOT NULL,
      senha TEXT NOT NULL,
      email TEXT NOT NULL
      );  
    """);
    //após criação de tabela foi criado um user de exemplo
    await database.execute(""" 
  INSERT INTO usuarios(login, senha, email) VALUES('admin', '123', 'cesar@gmail.com')
  """);
  }

  // essa função "abre" (e cria se necessário o banco SQLite). seu retorno é um objeto
  // que dá acesso a função CRUD no banco
  static Future<sql.Database> db() async {
    return sql.openDatabase(
      "listadeusuarios.db",
      version: 2,
      onCreate: (sql.Database database, int version) async {
        await criarTabelas(database);
      },
      onUpgrade: (sql.Database database, int oldVersion, int newVersion) async {
        await database.execute("DROP TABLE IF EXISTS usuarios");
        await criarTabelas(database);
      },
    );
  }

  // C: Create (inclui um item na tabela)
  static Future<int> incluirUsuario(Usuario usuario) async {
    final db = await DataAccessObject.db();
    final dados = {
      "login": usuario.login,
      "senha": usuario.senha,
      "email": usuario.email,
    };
    final idUsuarioIncluido = await db.insert("usuarios", dados);
    return idUsuarioIncluido;
  }

  // R: Read (consulta e retorna todos os Usuarios da tabela)
  static Future<List<Usuario>> obterUsuarios() async {
    final db = await DataAccessObject.db();
    // SELECT * FROM itens ORDER BY nome
    List<Map<String, dynamic>> maps = await db.query(
      "usuarios",
      orderBy: "login",
    );
    return maps.map((map) => Usuario.fromMap(map)).toList();
  }

  // R: Read (consulta e retorna um único Usuario pelo seu login)
  static Future<Usuario?> obterUsuarioPorLoginESenha(
    String login,
    String senha,
  ) async {
    final db = await DataAccessObject.db();
    List<Map<String, dynamic>> resultado = await db.query(
      "usuarios",
      where: "login = ? AND senha = ?",
      whereArgs: [login, senha],
    );

    if (resultado.length == 0) {
      return null;
    }
    return Usuario.fromMap(resultado[0]);
  }
}
