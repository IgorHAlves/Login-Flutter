import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:login/data_access_object.dart';
import 'package:login/tela_logado.dart';
import 'package:login/usuario.dart';

class CadastroUsuario extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _CadastroUsuario();
  }
}

class _CadastroUsuario extends State<CadastroUsuario> {
  var _loginController = TextEditingController();
  var _senhaController = TextEditingController();
  var _emailController = TextEditingController();

  void _cadastrar() async {
    var usuarioNovo = Usuario(
      id: 0,
      login: _loginController.text,
      senha: _senhaController.text,
      email: _emailController.text,
    );

    final idUsuario = await DataAccessObject.incluirUsuario(usuarioNovo);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TelaLogado(
          usuarioLogado: Usuario(
            id: idUsuario,
            login: usuarioNovo.login,
            senha: usuarioNovo.senha,
            email: usuarioNovo.email,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Cadastrar",
            style: TextStyle(
              fontWeight: FontWeight.bold, // Negrito
              fontSize: 25,
              color: const Color.fromARGB(255, 80, 20, 90),
            ),
          ),
          SizedBox(height: 30),
          Center(
            child: SizedBox(
              width: 300,
              child: TextField(
                controller: _loginController,
                mouseCursor: SystemMouseCursors.text,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Usuario",
                ),
              ),
            ),
          ),
          SizedBox(height: 25),
          Center(
            child: SizedBox(
              width: 300,
              child: TextField(
                controller: _senhaController,
                mouseCursor: SystemMouseCursors.text,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Senha",
                ),
              ),
            ),
          ),
          SizedBox(height: 25),
          Center(
            child: SizedBox(
              width: 300,
              child: TextField(
                controller: _emailController,
                mouseCursor: SystemMouseCursors.text,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "E-mail",
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Align(alignment: AlignmentGeometry.center),
              SizedBox(
                width: 125,
                child: FilledButton(
                  onPressed: () {
                    _cadastrar();
                  },
                  child: Text("Cadastrar"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
