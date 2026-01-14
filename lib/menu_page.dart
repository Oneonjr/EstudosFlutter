import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TelaMenu extends StatelessWidget {
  const TelaMenu({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. O ESPIÃO (MediaQuery)
    // Ele descobre o tamanho exato da tela naquele momento
    double largura = MediaQuery.of(context).size.width;

    // Definição do breakpoint (ponto de quebra)
    bool isMobile = largura < 600;

    return Scaffold(
      appBar: AppBar(
        title: Text("Menu (Largura: ${largura.toStringAsFixed(0)})"), // Mostra o tamanho no título
        backgroundColor: isMobile ? Colors.blue : Colors.deepPurple, // Muda a cor se for PC
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: isMobile 
              ? _buildMobileLayout(context) // Layout Celular (Vertical)
              : _buildTabletLayout(context), // Layout Tablet (Horizontal)
        ),
      ),
    );
  }

  // Layout Vertical (Column)
  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: _botoes(context), // Reusa os mesmos botões
    );
  }

  // Layout Horizontal (Row)
  Widget _buildTabletLayout(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: _botoes(context), // Reusa os mesmos botões
    );
  }

  // Lista de Botões (Para não repetir código)
  List<Widget> _botoes(BuildContext context) {
    return [
      ElevatedButton.icon(
        icon: const Icon(Icons.list_alt),
        label: const Text("Holerites"),
        onPressed: () => context.go('/holerites'),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        ),
      ),
      const SizedBox(width: 20, height: 20), // Espaço funciona tanto pra Row quanto pra Column
      ElevatedButton.icon(
        icon: const Icon(Icons.calculate),
        label: const Text("Calculadora"),
        onPressed: () => context.go('/calculadora'),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        ),
      ),
    ];
  }
}