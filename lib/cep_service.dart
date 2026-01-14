import 'package:dio/dio.dart';
import 'endereco_model.dart'; // Importe seu modelo

class CepService {
  final Dio _dio = Dio();

  // Mudou de Future<Map> para Future<Endereco>
  Future<Endereco> buscarCep(String cep) async {
    try {
      final response = await _dio.get('https://viacep.com.br/ws/$cep/json/');
      
      // AQUI A MÁGICA ACONTECE:
      // Passamos os dados brutos para a fábrica criar o objeto
      return Endereco.fromJson(response.data);
      
    } catch (e) {
      throw Exception("Falha ao buscar CEP");
    }
  }
}