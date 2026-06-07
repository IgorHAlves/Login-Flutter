import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:login/data_access_object.dart';
import 'package:login/tela_perfil.dart';
import 'package:login/usuario.dart';

class TelaLogado extends StatefulWidget {
  final Usuario usuarioLogado;

  const TelaLogado({required this.usuarioLogado});

  @override
  State<StatefulWidget> createState() {
    return _TelaLogado();
  }
}

class _TelaLogado extends State<TelaLogado> {
  List<Usuario> _usuarios = [];
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _carregarUsuarios();
  }

  void _carregarUsuarios() async {
    final usuarios = await DataAccessObject.obterUsuarios();
    setState(() {
      _usuarios = usuarios;
    });
  }

  @override
  Widget build(BuildContext context) {
    final titles = ['Lista de Usuários', 'Perfil'];
    final pages = [
      Column(
        children: [
          SizedBox(height: 30),
          Expanded(
            child: ListView.builder(
              itemCount: _usuarios.length,
              itemBuilder: (context, index) {
                final usuario = _usuarios[index];
                return ListTile(
                  title: Text(
                    usuario.login,
                    style: GoogleFonts.lato(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    usuario.email,
                    style: GoogleFonts.lato(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      TelaPerfil(usuario: widget.usuarioLogado),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          titles[_selectedIndex],
          style: GoogleFonts.lato(fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
      body: pages[_selectedIndex],
    );
  }
}
