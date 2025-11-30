import 'package:flutter/material.dart'; //Importando ferramentas do google pra identificar cores, botões e etc

import 'telas/login/splash_screen.dart'; // Dizendo onde está a tela splash

void main() {
  runApp(const MeuAppSebo()); //Chama o app
}

class MeuAppSebo extends StatelessWidget {
  //Configuração global e objeto fixo, não muda
  const MeuAppSebo({super.key});

  @override
  Widget build(BuildContext context) {
    //Onde vamos criar o widget
    return MaterialApp(
      //Widget raíz, vai configurar tudo
      debugShowCheckedModeBanner: false, //Tira o banner vermelho
      title: 'SebOOliveira',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFDF6E9), //Cor padrão
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5D4037)),
      ),
      home:
          TelaSplash(), //Sempre que a tela abrir, deverá mostrar a tela splash
    );
  }
}
