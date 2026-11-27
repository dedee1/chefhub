import 'dart:convert';

import 'package:chefhub/main.dart';
import 'package:chefhub/servicos/api_receitas.dart';
import 'package:chefhub/servicos/favoritos.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

// Os testes NÃO acessam a internet: usam um cliente http falso (MockClient)
// que responde como a DummyJSON responderia.

Map<String, dynamic> receitaJson(int id, String nome) => {
      'id': id,
      'name': nome,
      'ingredients': ['Ingrediente A', 'Ingrediente B'],
      'instructions': ['Passo um', 'Passo dois'],
      'prepTimeMinutes': 10,
      'cookTimeMinutes': 20,
      'servings': 2,
      'difficulty': 'Easy',
      'cuisine': 'Italian',
      'rating': 4.5,
    };

http.Response respostaJson(Object corpo, [int status = 200]) {
  return http.Response(
    jsonEncode(corpo),
    status,
    headers: {'content-type': 'application/json; charset=utf-8'},
  );
}

// Controle do servidor falso
bool apiComErro = false;
int requisicoes = 0;

void main() {
  setUp(() {
    apiComErro = false;
    requisicoes = 0;
    favoritos.limpar();

    apiReceitas = ApiReceitas(
      cliente: MockClient((requisicao) async {
        requisicoes++;
        if (apiComErro) return respostaJson({'message': 'erro'}, 500);

        final caminho = requisicao.url.path;
        if (caminho == '/recipes') {
          return respostaJson({
            'recipes': [receitaJson(1, 'Pizza Teste'), receitaJson(2, 'Bolo Teste')],
          });
        }
        if (caminho == '/recipes/search') {
          final termo = requisicao.url.queryParameters['q'];
          return respostaJson({
            'recipes': termo == 'pizza' ? [receitaJson(1, 'Pizza Teste')] : [],
          });
        }
        if (caminho == '/recipes/meal-type/dessert') {
          return respostaJson({
            'recipes': [receitaJson(3, 'Pudim Teste')],
          });
        }
        return respostaJson({'message': 'not found'}, 404);
      }),
    );
  });

  testWidgets('Pesquisa vazia mostra mensagem de erro', (tester) async {
    await tester.pumpWidget(const ChefHubApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pesquisar'));
    await tester.pump();

    expect(
      find.text('Digite o nome de uma receita para pesquisar.'),
      findsOneWidget,
    );
  });

  testWidgets('Redesenhar a tela não repete a consulta', (tester) async {
    await tester.pumpWidget(const ChefHubApp());
    await tester.pumpAndSettle();
    expect(requisicoes, 1);

    // Este toque chama setState (mostra o erro) e redesenha a tela inteira
    await tester.tap(find.text('Pesquisar'));
    await tester.pumpAndSettle();

    expect(requisicoes, 1);
  });

  testWidgets('Destaque -> Detalhes -> Início', (tester) async {
    await tester.pumpWidget(const ChefHubApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Pizza Teste'));
    await tester.tap(find.text('Pizza Teste'));
    await tester.pumpAndSettle();

    expect(find.text('Ingredientes'), findsOneWidget);
    expect(find.text('1. Passo um'), findsOneWidget);

    await tester.ensureVisible(find.text('Início'));
    await tester.tap(find.text('Início'));
    await tester.pumpAndSettle();
    expect(find.text('Bem-vindo ao ChefHub!'), findsOneWidget);
  });

  testWidgets('Pesquisa remota mostra resultados e lista vazia', (tester) async {
    await tester.pumpWidget(const ChefHubApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'pizza');
    await tester.tap(find.text('Pesquisar'));
    await tester.pumpAndSettle();
    expect(find.text('Resultados da pesquisa'), findsOneWidget);
    expect(find.text('Pizza Teste'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'xyz');
    await tester.tap(find.text('Pesquisar'));
    await tester.pumpAndSettle();
    expect(find.text('Nenhuma receita encontrada para "xyz".'), findsOneWidget);
  });

  testWidgets('Erro da API mostra "Tentar novamente"', (tester) async {
    apiComErro = true;
    await tester.pumpWidget(const ChefHubApp());
    await tester.pumpAndSettle();

    expect(find.text('Não foi possível carregar as receitas.'), findsOneWidget);

    apiComErro = false;
    await tester.ensureVisible(find.text('Tentar novamente'));
    await tester.tap(find.text('Tentar novamente'));
    await tester.pumpAndSettle();

    expect(find.text('Pizza Teste'), findsOneWidget);
  });

  testWidgets('Categoria lista receitas da API', (tester) async {
    await tester.pumpWidget(const ChefHubApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Sobremesa'));
    await tester.tap(find.text('Sobremesa'));
    await tester.pumpAndSettle();

    expect(find.text('Receitas de Sobremesa'), findsOneWidget);
    expect(find.text('Pudim Teste'), findsOneWidget);
  });

  testWidgets('Favorito marcado nos detalhes aparece em Favoritos',
      (tester) async {
    await tester.pumpWidget(const ChefHubApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Pizza Teste'));
    await tester.tap(find.text('Pizza Teste'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Adicionar aos favoritos'));
    await tester.pumpAndSettle();
    expect(favoritos.quantidade, 1);

    await tester.ensureVisible(find.text('Início'));
    await tester.tap(find.text('Início'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Favoritos'));
    await tester.pumpAndSettle();

    expect(find.text('Meus favoritos'), findsOneWidget);
    expect(find.text('Pizza Teste'), findsOneWidget);
  });
}
