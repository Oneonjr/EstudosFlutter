// imc_service.dart
class ImcService {
  
  // Função estática ou normal? Como não guardamos estado aqui, pode ser normal.
  // Retorna uma String com o resultado completo.
  String calcular(String textPeso, String textAltura) {
    // 1. Limpeza
    textPeso = textPeso.replaceAll(',', '.');
    textAltura = textAltura.replaceAll(',', '.');

    // 2. Conversão
    double? peso = double.tryParse(textPeso);
    double? altura = double.tryParse(textAltura);

    // 3. Validação
    if (peso == null || altura == null) {
      return "Por favor, digite números válidos!";
    }
    if (altura <= 0 || peso <= 0) {
      return "Peso e altura devem ser maiores que zero!";
    }

    // 4. Cálculo
    double alturaMetros = altura / 100;
    double imc = peso / (alturaMetros * alturaMetros);

    // 5. Classificação
    return _gerarMensagem(imc);
  }

  // Método privado (só essa classe usa) para classificar
  String _gerarMensagem(double imc) {
    String classificacao;
    if (imc < 18.6) {
      classificacao = "Abaixo do Peso";
    } else if (imc < 24.9) {
      classificacao = "Peso Ideal";
    } else if (imc < 29.9) {
      classificacao = "Levemente Acima do Peso";
    } else if (imc < 34.9) {
      classificacao = "Obesidade Grau I";
    } else if (imc < 39.9) {
      classificacao = "Obesidade Grau II";
    } else {
      classificacao = "Obesidade Grau III";
    }
    
    return "IMC: ${imc.toStringAsPrecision(3)}\n$classificacao";
  }
}