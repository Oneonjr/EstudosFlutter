void main() {
  print("1. Começando a missão...");
  
  buscarDadosNaInternet();
  
  print("2. Fim do main.");
}

// O 'Future' indica que isso vai demorar um pouco
// O 'async' habilita o uso de 'await' (espera)
Future<void> buscarDadosNaInternet() async {
  print("3. Iniciando download...");
  
  // Simula uma demora de 2 segundos (como se fosse uma API lenta)
  await Future.delayed(Duration(seconds: 2));
  
  print("4. Download concluído!");
}