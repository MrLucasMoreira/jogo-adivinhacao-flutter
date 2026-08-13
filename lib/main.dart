import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: Scaffold(body: Jogo())));
}

class Jogo extends StatefulWidget {
  const Jogo({super.key});

  @override
  State<Jogo> createState() => _JogoState();
}

class _JogoState extends State<Jogo> {
  // RANDOM AQUI PROF. MAURO
  int numeroSorteado = Random().nextInt(5) + 1;
  String mensagem = 'Escolha um número de 1 a 5';

  void verificarNumero(int numeroEscolhido) {
    setState(() {
      if (numeroEscolhido == numeroSorteado) {
        mensagem = 'Você acertou!';
      } else {
        mensagem = 'Você errou!';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Adivinhe o número', style: TextStyle(fontSize: 28)),
          const SizedBox(height: 20),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(
                onPressed: () {
                  verificarNumero(1);
                },
                child: const Text('1'),
              ),
              TextButton(
                onPressed: () {
                  verificarNumero(2);
                },
                child: const Text('2'),
              ),
              TextButton(
                onPressed: () {
                  verificarNumero(3);
                },
                child: const Text('3'),
              ),
              TextButton(
                onPressed: () {
                  verificarNumero(4);
                },
                child: const Text('4'),
              ),
              TextButton(
                onPressed: () {
                  verificarNumero(5);
                },
                child: const Text('5'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(mensagem),
        ],
      ),
    );
  }
}
