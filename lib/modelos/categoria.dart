import 'package:flutter/material.dart';

class Categoria {
  const Categoria(this.nome, this.icone, this.tipoApi);

  // Nome exibido no app
  final String nome;
  final IconData icone;

  // Valor usado na rota da API: /recipes/meal-type/{tipoApi}
  final String tipoApi;
}
