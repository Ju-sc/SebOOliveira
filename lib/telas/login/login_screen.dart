import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

//Apenas a configuração do Widget
class TelaLogin extends StatefulWidget {
  const TelaLogin({super.key});

  @override
  State<TelaLogin> createState() => _TelaLoginState();
}

// Aqui fica o código mermo, aquele primeiro meio que faz a ligação
class _TelaLoginState extends State<TelaLogin> {
  // Variável de controle de erro
  String? mensagemErro;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.center, // Centraliza horizontalmente
              mainAxisAlignment:
                  MainAxisAlignment.center, // Centraliza verticalmente
              children: <Widget>[
                Image.asset(
                  'assets/images/Logo.png',
                  width: 150,
                  height: 150,
                  fit: BoxFit.contain,
                ),

                SizedBox(height: 20),

                Text(
                  'Bem-vindo ao SebOOliveira',
                  style: GoogleFonts.quicksand(
                    textStyle: TextStyle(
                      fontSize: 24,
                      color: Color.fromARGB(255, 125, 80, 64),
                    ),
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 50),

                // Input de login
                SizedBox(
                  width: 300,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Digite seu usuário ou matrícula',
                      errorText: mensagemErro, // Aqui onde vai usar a variável
                      filled: true,
                      fillColor: Color.fromARGB(255, 255, 245, 231),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      labelText: 'Usuário ou Matrícula',
                      labelStyle: TextStyle(
                        color: Color.fromARGB(255, 125, 80, 64), // Cor marrom
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 35),

                // Input de senha
                SizedBox(
                  width: 300,
                  child: TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Digite sua senha",
                      errorText: mensagemErro, // Aqui onde vai usar a variável
                      filled: true,
                      fillColor: Color.fromARGB(255, 255, 245, 231),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      labelText: 'Senha',
                      labelStyle: TextStyle(
                        color: Color.fromARGB(255, 125, 80, 64), // Cor marrom
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 50), // Espaçamento antes do botão
                // Botão login
                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      // Aqui é para setar a mensagem de erro somente após o clique
                      setState(() {
                        mensagemErro = 'Usuário ou senha incorretos.';
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromRGBO(255, 211, 155, 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    child: Text('Login', style: TextStyle(fontSize: 18)),
                  ),
                ),
              ], // Fecha children
            ), // Fecha Column
          ), // Fecha SingleChildScrollView
        ), // Fecha Center
      ), // Fecha SafeArea
    ); // Fecha Scaffold
  } // Fecha build
} // Fecha class
