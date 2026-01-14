import 'package:flutter/material.dart';
import 'imc_service.dart';

class CalculadoraIMC extends StatefulWidget {
  const CalculadoraIMC({super.key});

  @override
  State<CalculadoraIMC> createState() => _CalculadoraIMCState();
  
}

class _CalculadoraIMCState extends State<CalculadoraIMC> {
  final ImcService _service = ImcService();
  
  // 1. CONTROLADORES (São os "olheiros" dos campos de texto)
  final TextEditingController pesoController = TextEditingController();
  final TextEditingController alturaController = TextEditingController();
  
  // Variável para guardar o resultado
  String mensagem = "Informe seus dados para calcular";

  // 2. A LÓGICA (O Cérebro - VAMOS IMPLEMENTAR DEPOIS)
  void _calcular() {
    // A tela só pede para o serviço calcular e exibe o resultado.
    // Ela não sabe COMO a conta é feita.
    String resultado = _service.calcular(pesoController.text, alturaController.text);
    
    setState(() {
      mensagem = resultado;
    });
    
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora de IMC"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.monitor_weight, size: 80, color: Colors.blue),
            const SizedBox(height: 20),
            
            // CAMPO PESO
            TextField(
              controller: pesoController, // <--- O Controlador vigia este campo
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Peso (kg)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            // CAMPO ALTURA
            TextField(
              controller: alturaController, // <--- O Controlador vigia este aqui
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Altura (cm)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // BOTÃO DE AÇÃO
            SizedBox(
              width: double.infinity, // Ocupa a largura toda
              height: 50,
              child: ElevatedButton(
                onPressed: _calcular, // Chama a função lá de cima
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                ),
                child: const Text("Calcular IMC"),
              ),
            ),
            const SizedBox(height: 20),

            // RESULTADO
            Text(
              mensagem,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}