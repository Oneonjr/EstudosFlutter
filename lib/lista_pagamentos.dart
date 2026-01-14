import 'package:flutter/material.dart';

class ListaPagamentos extends StatelessWidget {
  ListaPagamentos({super.key});

  // MOCK DE DADOS (Como se viesse da API Laravel)
  final List<Map<String, String>> holerites = [
    {"mes": "Janeiro/2025", "valor": "R\$ 5.200,00", "status": "Pago"},
    {"mes": "Dezembro/2024", "valor": "R\$ 5.100,00", "status": "Pago"},
    {"mes": "Novembro/2024", "valor": "R\$ 5.100,00", "status": "Pago"},
    {"mes": "Outubro/2024", "valor": "R\$ 5.100,00", "status": "Pago"},
    {"mes": "Setembro/2024", "valor": "R\$ 4.800,00", "status": "Pago"},
    {"mes": "Agosto/2024", "valor": "R\$ 4.800,00", "status": "Pago"},
    {"mes": "Julho/2024", "valor": "R\$ 4.800,00", "status": "Pago"},
    // Adicionei mais itens para garantir que precise de scroll
    {"mes": "Junho/2024", "valor": "R\$ 4.800,00", "status": "Pago"},
    {"mes": "Maio/2024", "valor": "R\$ 4.500,00", "status": "Pago"},
    {"mes": "Abril/2024", "valor": "R\$ 4.500,00", "status": "Pago"},
    {"mes": "Março/2024", "valor": "R\$ 4.500,00", "status": "Pago"},
    {"mes": "Fevereiro/2024", "valor": "R\$ 4.500,00", "status": "Pago"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Meus Holerites"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      // LISTVIEW.BUILDER: O segredo da performance
      body: ListView.builder(
        itemCount: holerites.length, // Total de itens
        itemBuilder: (context, index) {
          final item = holerites[index];
          
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            elevation: 3, // Sombra do card
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.indigoAccent,
                child: Icon(Icons.attach_money, color: Colors.white),
              ),
              title: Text(item["mes"]!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("Status: ${item["status"]}"),
              trailing: Text(
                item["valor"]!,
                style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 15),
              ),
              onTap: () {
                print("Abriu holerite de ${item['mes']}");
              },
            ),
          );
        },
      ),
    );
  }
}