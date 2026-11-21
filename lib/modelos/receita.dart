import 'package:flutter/material.dart';

class Receita {
  // Método construtor
  const Receita({
    required this.nome,
    required this.categoria,
    required this.tempoPreparo,
    required this.ingredientes,
    this.modoPreparo,
    this.destaque = false,
  });

  final String nome;
  final String categoria;
  final String tempoPreparo;
  final List<String> ingredientes;

  // '?' -> Pode ser que a receita ainda não tenha modo de preparo
  final String? modoPreparo;

  // Indica se a receita aparece em "Receitas em destaque" na tela inicial
  final bool destaque;
}

class Categoria {
  const Categoria(this.nome, this.icone);

  final String nome;
  final IconData icone;
}
