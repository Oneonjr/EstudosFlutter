class Endereco {
  // Atributos finais (imutáveis)
  final String rua;
  final String bairro;
  final String cidade;
  final String cep;

  // Construtor padrão
  Endereco({
    required this.rua,
    required this.bairro,
    required this.cidade,
    required this.cep,
  });

  // O MÉTODO MÁGICO: fromJson
  // Ele recebe o Map bagunçado da API e devolve um Objeto bonitinho
  factory Endereco.fromJson(Map<String, dynamic> json) {
    return Endereco(
      // Mapeamos os nomes que vêm da API (logradouro) para os nomes da nossa classe (rua)
      rua: json['logradouro'] ?? '', // O '??' protege contra nulos
      bairro: json['bairro'] ?? '',
      cidade: json['localidade'] ?? '',
      cep: json['cep'] ?? '',
    );
  }
}