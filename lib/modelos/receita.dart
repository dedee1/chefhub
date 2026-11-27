class Receita {
  // Método construtor
  const Receita({
    required this.id,
    required this.nome,
    required this.ingredientes,
    required this.modoPreparo,
    this.tempoPreparo,
    this.tempoCozimento,
    this.porcoes,
    this.dificuldade,
    this.cozinha,
    this.imagem,
    this.nota,
  });

  // Obrigatórios: sem eles a receita não faz sentido
  final int id;
  final String nome;
  final List<String> ingredientes;
  final List<String> modoPreparo;

  // '?' -> Opcionais: se a API não mandar, a tela simplesmente não mostra
  final int? tempoPreparo;
  final int? tempoCozimento;
  final int? porcoes;
  final String? dificuldade;
  final String? cozinha;
  final String? imagem;
  final double? nota;

  // Tempo total em minutos (preparo + cozimento)
  int? get tempoTotal {
    if (tempoPreparo == null && tempoCozimento == null) return null;
    return (tempoPreparo ?? 0) + (tempoCozimento ?? 0);
  }

  // Converte um item do JSON da DummyJSON em Receita, validando os tipos.
  // Campos da API: id, name, ingredients, instructions, prepTimeMinutes,
  // cookTimeMinutes, servings, difficulty, cuisine, image, rating.
  factory Receita.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final nome = json['name'];
    final ingredientes = json['ingredients'];
    final instrucoes = json['instructions'];

    if (id is! int ||
        nome is! String ||
        ingredientes is! List ||
        instrucoes is! List) {
      throw const FormatException('Receita inválida');
    }

    final nota = json['rating'];

    return Receita(
      id: id,
      nome: nome,
      ingredientes: ingredientes.whereType<String>().toList(),
      modoPreparo: instrucoes.whereType<String>().toList(),
      tempoPreparo: _inteiro(json['prepTimeMinutes']),
      tempoCozimento: _inteiro(json['cookTimeMinutes']),
      porcoes: _inteiro(json['servings']),
      dificuldade: _texto(json['difficulty']),
      cozinha: _texto(json['cuisine']),
      imagem: _texto(json['image']),
      nota: nota is num ? nota.toDouble() : null,
    );
  }

  static int? _inteiro(Object? valor) => valor is int ? valor : null;

  static String? _texto(Object? valor) =>
      valor is String && valor.isNotEmpty ? valor : null;
}
