import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:login/cadastro_usuario.dart';
import 'package:login/data_access_object.dart';
import 'package:login/tela_logado.dart';

class Login extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _Login();
  }
}

class _Login extends State<Login> {
  var _loginController = TextEditingController();
  var _senhaController = TextEditingController();

  bool logado = false;

  void _logar() async {
    final usuario = await DataAccessObject.obterUsuarioPorLoginESenha(
      _loginController.text,
      _senhaController.text,
    );

    setState(() {
      logado = usuario != null;
    });

    if (logado) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TelaLogado(usuarioLogado: usuario!),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Login",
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
                obscureText: true,
                mouseCursor: SystemMouseCursors.text,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Senha",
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
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CadastroUsuario(),
                      ),
                    );
                  },
                  child: Text("Cadastrar"),
                ),
              ),
              SizedBox(width: 30),
              SizedBox(
                width: 125,
                child: FilledButton(
                  onPressed: () {
                    _logar();
                  },
                  child: Text("Entrar"),
                ),
              ),
              SizedBox(width: 25),
            ],
          ),
        ],
      ),
    );
  }
}
