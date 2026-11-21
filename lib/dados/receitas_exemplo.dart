import 'package:chefhub/modelos/receita.dart';
import 'package:flutter/material.dart';

// Dados de exemplo enquanto o app ainda não tem banco de dados/API.

const List<Categoria> categorias = [
  Categoria('Café da manhã', Icons.breakfast_dining),
  Categoria('Almoço', Icons.lunch_dining),
  Categoria('Sobremesa', Icons.cake),
];

const List<Receita> receitas = [
  Receita(
    nome: 'Macarrão à bolonhesa',
    categoria: 'Almoço',
    tempoPreparo: '40 min',
    destaque: true,
    ingredientes: [
      '500 g de macarrão',
      '400 g de carne moída',
      '1 lata de molho de tomate',
      '1 cebola picada',
      '2 dentes de alho',
      'Sal e azeite a gosto',
    ],
    modoPreparo:
        'Cozinhe o macarrão em água com sal. Em outra panela, refogue a cebola '
        'e o alho no azeite, junte a carne e deixe dourar. Acrescente o molho '
        'de tomate e cozinhe por 15 minutos. Misture com o macarrão e sirva.',
  ),
  Receita(
    nome: 'Bolo de chocolate',
    categoria: 'Sobremesa',
    tempoPreparo: '50 min',
    destaque: true,
    ingredientes: [
      '3 ovos',
      '2 xícaras de farinha de trigo',
      '1 xícara de chocolate em pó',
      '1 xícara de açúcar',
      '1 xícara de leite',
      '1/2 xícara de óleo',
      '1 colher de sopa de fermento',
    ],
    modoPreparo:
        'Bata os ovos, o açúcar, o leite e o óleo. Junte a farinha e o '
        'chocolate e misture bem. Por último, adicione o fermento. Asse em '
        'forno a 180 °C por cerca de 35 minutos.',
  ),
  Receita(
    nome: 'Panqueca americana',
    categoria: 'Café da manhã',
    tempoPreparo: '20 min',
    ingredientes: [
      '1 xícara de farinha de trigo',
      '1 ovo',
      '3/4 de xícara de leite',
      '1 colher de sopa de açúcar',
      '1 colher de chá de fermento',
    ],
    modoPreparo:
        'Misture todos os ingredientes até formar uma massa lisa. Despeje '
        'pequenas porções em frigideira untada e doure dos dois lados.',
  ),
  Receita(
    nome: 'Pão de queijo',
    categoria: 'Café da manhã',
    tempoPreparo: '45 min',
    ingredientes: [
      '500 g de polvilho azedo',
      '1 xícara de leite',
      '1/2 xícara de óleo',
      '2 ovos',
      '200 g de queijo meia cura ralado',
      'Sal a gosto',
    ],
    modoPreparo:
        'Ferva o leite com o óleo e o sal e escalde o polvilho. Deixe amornar, '
        'junte os ovos e o queijo e sove até ficar homogêneo. Faça bolinhas e '
        'asse a 200 °C por 25 minutos.',
  ),
  Receita(
    nome: 'Frango grelhado com legumes',
    categoria: 'Almoço',
    tempoPreparo: '30 min',
    ingredientes: [
      '2 filés de peito de frango',
      '1 abobrinha',
      '1 cenoura',
      'Brócolis a gosto',
      'Sal, limão e azeite',
    ],
    modoPreparo:
        'Tempere o frango com sal e limão e grelhe em frigideira com azeite. '
        'Cozinhe os legumes no vapor e sirva junto.',
  ),
  // Receita sem modo de preparo, para mostrar o uso do '??' na tela de detalhes
  Receita(
    nome: 'Pudim de leite',
    categoria: 'Sobremesa',
    tempoPreparo: '1 h 30 min',
    ingredientes: [
      '1 lata de leite condensado',
      '2 medidas (da lata) de leite',
      '3 ovos',
      '1 xícara de açúcar para a calda',
    ],
  ),
];

List<Receita> receitasEmDestaque() {
  return receitas.where((receita) => receita.destaque).toList();
}

List<Receita> receitasDaCategoria(Categoria categoria) {
  return receitas
      .where((receita) => receita.categoria == categoria.nome)
      .toList();
}

List<Receita> pesquisarReceitas(String termo) {
  final termoMinusculo = termo.toLowerCase();
  return receitas
      .where((receita) => receita.nome.toLowerCase().contains(termoMinusculo))
      .toList();
}
