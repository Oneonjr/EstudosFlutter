import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'storage_service.dart';
import 'user_provider.dart';


class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  // 1. A Chave Global do Formulário (Identidade única desse form)
  final _formKey = GlobalKey<FormState>();
  
  // Controladores para capturar o texto
  final _emailController = TextEditingController();
  final _senhaController = TextEditingController();

  final StorageService _storage = StorageService();

  // void _fazerLogin() {
  //   // 2. A Mágica da Validação
  //   // Esse comando roda o 'validator' de todos os campos abaixo
  //   if (_formKey.currentState!.validate()) {
      
  //     // Se validou, simulamos o login
  //     print("Login validado! Email: ${_emailController.text}");
      
  //     // Navega para a Home (substituindo a tela de login para não poder voltar)
  //     context.go('/'); 
  //   }
  // }

  void _fazerLogin() {
    if (_formKey.currentState!.validate()) {
      
      // SIMULAÇÃO: O Laravel retornaria este token gigante
      String tokenFalso = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...";
      
      // Salvar no disco antes de mudar de tela
      _storage.salvarToken(tokenFalso).then((_) {
        // SALVAR NO ESTADO GLOBAL (RIVERPOD)
        // O "ref.read" lê o provider e chama a função login
        ref.read(userProvider.notifier).login("Oneon Real", "Tech Lead");

        // Só navega depois que salvou
        context.go('/'); 
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView( // Para não quebrar se o teclado subir
          padding: const EdgeInsets.all(20),
          child: Form( // <--- O PAI DE TODOS
            key: _formKey, // Conecta a chave aqui
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.people_alt, size: 100, color: Colors.blue),
                const SizedBox(height: 30),
                const Text("Portal RH", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 30),

                // CAMPO EMAIL (Note que é TextFormField, não TextField)
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: "E-mail Corporativo",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                  ),
                  // VALIDATOR: A lógica de validação (retorna String se erro, null se ok)
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'O e-mail é obrigatório';
                    }
                    if (!value.contains('@')) {
                      return 'Digite um e-mail válido';
                    }
                    return null; // Sem erros
                  },
                ),
                const SizedBox(height: 20),

                // CAMPO SENHA
                TextFormField(
                  controller: _senhaController,
                  obscureText: true, // Esconde a senha
                  decoration: const InputDecoration(
                    labelText: "Senha",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'A senha é obrigatória';
                    }
                    if (value.length < 6) {
                      return 'A senha deve ter pelo menos 6 caracteres';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),

                // BOTÃO ENTRAR
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _fazerLogin,
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
                    child: const Text("ACESSAR SISTEMA"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}