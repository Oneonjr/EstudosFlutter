import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'user_provider.dart';

class dashboardPage extends ConsumerWidget {
  const dashboardPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final usuario = ref.watch(userProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _header(usuario),
            _stories(),
            _gridMenu(),
            BottomNavigationBar(
              fixedColor: Colors.indigo,
              items:  const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.list_alt),
                label: 'Holerites',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.calculate),
                label: 'Calculadora',
              ),
            ],)
          ],
        ),
      ),
    );
  }

  Widget _header(User? usuario) {
    return Container(
      padding: const EdgeInsets.only(
        top: 25,
        left:20,
        right: 20,
        bottom: 25,
      ),
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.indigo,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const CircleAvatar(
              radius: 30,
              backgroundColor: Colors.indigoAccent,
              child: Icon(Icons.person, size: 40, color: Colors.white),
            ),
          ),

          const SizedBox(width: 25),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Olá ${usuario?.nome ?? 'Visitante'},",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
              Text(
                usuario?.cargo ?? '',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

Widget _stories() {
    return Container(
      height: 100, // Altura total da área de stories
      margin: const EdgeInsets.symmetric(vertical: 10), // Afastamento vertical
      child: ListView(
        scrollDirection: Axis.horizontal,
        // DICA: padding no ListView evita que o primeiro item fique colado na borda
        padding: const EdgeInsets.symmetric(horizontal: 10), 
        children: [
          // Aqui eu simulo um loop (como um foreach no Blade)
          _storyItem("Avisos", Colors.redAccent, Icons.warning_amber_rounded),
          _storyItem("Novidades", Colors.blueAccent, Icons.new_releases),
          _storyItem("Eventos", Colors.purpleAccent, Icons.event),
          _storyItem("Treinamentos", Colors.orangeAccent, Icons.school),
          _storyItem("RH", Colors.green, Icons.people),
          _storyItem("Benefícios", Colors.teal, Icons.card_giftcard),
        ],
      ),
    );
  }

  Widget _storyItem(String title, Color color, IconData icon) {
    return Container(
      width: 80, // Largura fixa para cada item manter o padrão
      margin: const EdgeInsets.symmetric(horizontal: 5), // Espaço entre as bolinhas
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 1. A Borda Colorida (O anel do story)
          Container(
            padding: const EdgeInsets.all(3), // Espessura da borda branca interna
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.indigo, // Cor da borda externa (ou gradiente)
                width: 2,
              ),
            ),
            // 2. O Avatar em si
            child: CircleAvatar(
              radius: 30, // Tamanho da bola
              backgroundColor: color.withOpacity(0.2), // Fundo suave
              child: Icon(icon, color: color, size: 30), // Ícone ou Foto
              // Se fosse foto: backgroundImage: NetworkImage('url...'),
            ),
          ),
          
          const SizedBox(height: 8), // Espaço entre bola e texto
          
          // 3. O Texto Embaixo
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 1, // Garante que não quebre linha
            overflow: TextOverflow.ellipsis, // Coloca "..." se for muito grande
            style: const TextStyle(
              fontSize: 12, 
              color: Colors.black87,
              fontWeight: FontWeight.w500
            ),
          ),
        ],
      ),
    );
  }


  Widget _gridMenu() {
    return GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(20),
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          ElevatedButton.icon(
            icon: const Icon(Icons.list_alt),
            label: const Text("Holerites"),
            onPressed: () {},
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.calculate),
            label: const Text("Calculadora"),
            onPressed: () {},
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.event),
            label: const Text("Eventos"),
            onPressed: () {},
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.school),
            label: const Text("Treinamentos"),
            onPressed: () {},
          ),
        ],
    );
  }


}