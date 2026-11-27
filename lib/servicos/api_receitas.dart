import 'dart:convert';

import 'package:chefhub/modelos/receita.dart';
import 'package:http/http.dart' as http;

class ApiReceitas {
  ApiReceitas({http.Client? cliente}) : _cliente = cliente ?? http.Client();

  final http.Client _cliente;

  static const String _host = 'dummyjson.com';
  static const Duration _tempoLimite = Duration(seconds: 10);

  Future<List<Receita>> receitasEmDestaque() {
    return _buscarLista('/recipes', {
      'sortBy': 'rating',
      'order': 'desc',
      'limit': '10',
    });
  }

  Future<List<Receita>> pesquisar(String termo) {
    return _buscarLista('/recipes/search', {'q': termo});
  }

  Future<List<Receita>> porTipoDeRefeicao(String tipo) {
    return _buscarLista('/recipes/meal-type/$tipo', null);
  }


  Future<List<Receita>> _buscarLista(
    String caminho,
    Map<String, String>? parametros,
  ) async {
    final resposta = await _cliente
        .get(Uri.https(_host, caminho, parametros))
        .timeout(_tempoLimite);

    if (resposta.statusCode != 200) {
      throw Exception('HTTP ${resposta.statusCode}');
    }

    final dados = jsonDecode(resposta.body);
    if (dados is! Map<String, dynamic>) {
      throw const FormatException('Formato inválido');
    }

    final lista = dados['recipes'];
    if (lista is! List) {
      throw const FormatException('Campo "recipes" ausente');
    }

    return lista.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Receita inválida');
      }
      return Receita.fromJson(item);
    }).toList();
  }
}

ApiReceitas apiReceitas = ApiReceitas();
