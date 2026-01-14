import 'package:flutter/material.dart';

class BotaoPerigo extends StatelessWidget {
  const BotaoPerigo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      padding: const EdgeInsets.all(10.0),
      child: const Text(
        'NÃO CLIQUE AQUI',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}