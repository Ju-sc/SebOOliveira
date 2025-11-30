import 'package:flutter/material.dart';
import 'login_screen.dart'; // Import da tela de login (vizinhas de pasta)

class TelaSplash extends StatefulWidget {
  const TelaSplash({super.key});

  @override
  State<TelaSplash> createState() => _TelaSplashState();
}

class _TelaSplashState extends State<TelaSplash> {
  // 1. A VARIÁVEL DE TAMANHO
  // Começa com 1.0 (tamanho original)
  double _tamanhoLogo = 1.0;

  @override
  void initState() {
    super.initState();

    // A NAVEGAÇÃO (Continua igual: espera 3s e sai)
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const TelaLogin()),
      );
    });

    // A ANIMAÇÃO (O empurrão inicial)
    // Pequeno atraso só para garantir que a tela desenhou antes de animar
    Future.delayed(const Duration(milliseconds: 100), () {
      _animarLogo();
    });
  }

  // 2. A FUNÇÃO QUE FAZ O LOOP (Frente e Trás)
  void _animarLogo() {
    setState(() {
      // Se o tamanho for 1.0, vira 1.2 (cresce 20%). Senão, volta pra 1.0.
      _tamanhoLogo = (_tamanhoLogo == 1.0) ? 1.2 : 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // 3. O WIDGET DE ANIMAÇÃO
        child: AnimatedScale(
          scale: _tamanhoLogo, // O tamanho atual (controlado pela variável)
          duration: const Duration(seconds: 1), // Demora 1 segundo para mudar
          curve: Curves
              .easeInOut, // O movimento é suave (começa lento, acelera, freia)
          // O SEGREDO DO LOOP:
          // Quando a animação terminar (onEnd), chamamos a função de novo
          // para inverter o tamanho eternamente.
          onEnd: () {
            _animarLogo();
          },

          child: Image.asset(
            'assets/images/logo.png',
            width: 200, // Tamanho base da imagem
          ),
        ),
      ),
    );
  }
}
