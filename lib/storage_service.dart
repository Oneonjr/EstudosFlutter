import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  // Salvar um texto (ex: Token JWT)
  Future<void> salvarToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token_jwt', token); // Chave, Valor
    print("Token salvo no disco: $token");
  }

  // Ler o texto
  Future<String?> lerToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token_jwt'); // Retorna null se não existir
  }

  // Limpar (Logout)
  Future<void> limparTudo() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    print("Dados apagados do disco.");
  }
}