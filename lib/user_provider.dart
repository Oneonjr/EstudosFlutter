import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

// O MODELO DO USUÁRIO (Simples por enquanto)
class User {
  final String nome;
  final String cargo;
  
  User({required this.nome, required this.cargo});
}

// O ESTADO (STATE NOTIFIER)
// Pense nisso como um "Service" do Laravel que guarda o estado na memória
class UserNotifier extends StateNotifier<User?> {
  UserNotifier() : super(null);// Começa vazio (ninguém logado)

  // Método para fazer login
  void login(String nome, String cargo) {
    state = User(nome: nome, cargo: cargo);
  }

  // Método para fazer logout
  void logout() {
    state = null;
  }
}

// O PROVEDOR GLOBAL (A variável que vamos acessar nas telas)
final userProvider = StateNotifierProvider<UserNotifier, User?>((ref) {
  return UserNotifier();
});