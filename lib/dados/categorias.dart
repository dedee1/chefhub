import 'package:chefhub/modelos/categoria.dart';
import 'package:flutter/material.dart';

// As categorias ficam fixas no app; as receitas de cada uma vêm da API.
const List<Categoria> categorias = [
  Categoria('Café da manhã', Icons.breakfast_dining, 'breakfast'),
  Categoria('Almoço', Icons.lunch_dining, 'lunch'),
  Categoria('Jantar', Icons.dinner_dining, 'dinner'),
  Categoria('Lanche', Icons.fastfood, 'snack'),
  Categoria('Sobremesa', Icons.cake, 'dessert'),
];
