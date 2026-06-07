import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:login/usuario.dart';

class TelaPerfil extends StatelessWidget {
  final Usuario usuario;

  const TelaPerfil({required this.usuario});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.person, size: 80, color: Colors.blueGrey),
          SizedBox(height: 16),
          Text(
            usuario.login,
            style: GoogleFonts.lato(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            usuario.email,
            style: GoogleFonts.lato(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
