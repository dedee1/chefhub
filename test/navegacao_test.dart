import 'package:chefhub/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Pesquisa vazia mostra mensagem de erro', (tester) async {
    await tester.pumpWidget(const ChefHubApp());

    await tester.tap(find.text('Pesquisar'));
    await tester.pump();

    expect(
      find.text('Digite o nome de uma receita para pesquisar.'),
      findsOneWidget,
    );
  });

  testWidgets('Início -> Resultados -> Detalhes -> Início', (tester) async {
    await tester.pumpWidget(const ChefHubApp());

    await tester.enterText(find.byType(TextField), 'bolo');
    await tester.tap(find.text('Pesquisar'));
    await tester.pumpAndSettle();
    expect(find.text('Resultados da pesquisa'), findsOneWidget);

    await tester.tap(find.text('Bolo de chocolate'));
    await tester.pumpAndSettle();
    expect(find.text('Ingredientes'), findsOneWidget);

    await tester.ensureVisible(find.text('Início'));
    await tester.tap(find.text('Início'));
    await tester.pumpAndSettle();
    expect(find.text('Bem-vindo ao ChefHub!'), findsOneWidget);
  });

  testWidgets('Início -> Categoria -> Detalhes -> Voltar', (tester) async {
    await tester.pumpWidget(const ChefHubApp());

    await tester.tap(find.text('Sobremesa'));
    await tester.pumpAndSettle();
    expect(find.text('Receitas de Sobremesa'), findsOneWidget);

    await tester.tap(find.text('Pudim de leite'));
    await tester.pumpAndSettle();
    expect(find.text('Modo de preparo indisponível.'), findsOneWidget);

    await tester.ensureVisible(find.text('Voltar'));
    await tester.tap(find.text('Voltar'));
    await tester.pumpAndSettle();
    expect(find.text('Receitas de Sobremesa'), findsOneWidget);
  });

  testWidgets('Destaque da tela inicial abre os detalhes', (tester) async {
    await tester.pumpWidget(const ChefHubApp());

    await tester.ensureVisible(find.text('Macarrão à bolonhesa'));
    await tester.tap(find.text('Macarrão à bolonhesa'));
    await tester.pumpAndSettle();

    expect(find.text('Modo de preparo'), findsOneWidget);
  });
}
