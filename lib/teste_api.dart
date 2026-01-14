import 'package:flutter/material.dart';
import 'cep_service.dart';

class TesteApiPage extends StatefulWidget {
  const TesteApiPage({super.key});

  @override
  State<TesteApiPage> createState() => _TesteApiPageState();
}

class _TesteApiPageState extends State<TesteApiPage> {
  final _cepController = TextEditingController();
  String _resultado = "Digite um CEP e clique no botão";
  final CepService _service = CepService();
  
  bool _carregando = false; // Para mostrar um loading

  void _buscar() async {
    // 1. Inicia Loading
    setState(() {
      _carregando = true;
      _resultado = "Carregando...";
    });

    try {
      // 2. Chama a API (await espera a resposta)
      final dados = await _service.buscarCep(_cepController.text);
      
      // 3. Sucesso: Atualiza a tela com os dados
      setState(() {
        _resultado = "Rua: ${dados.rua}\nBairro: ${dados.bairro}\nCidade: ${dados.cidade}";
      });
    } catch (e) {
      // 4. Erro
      setState(() {
        _resultado = "Erro ao buscar!";
      });
    } finally {
      // 5. Desliga Loading (acontece no sucesso ou erro)
      setState(() {
        _carregando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Teste de API (Dio)")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _cepController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Digite o CEP (apenas números)"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _buscar,
              child: const Text("Consultar API"),
            ),
            const SizedBox(height: 30),
            
            // Se estiver carregando, mostra a bolinha girando. Se não, mostra o texto.
            _carregando 
                ? const CircularProgressIndicator()
                : Text(_resultado, style: const TextStyle(fontSize: 18), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}