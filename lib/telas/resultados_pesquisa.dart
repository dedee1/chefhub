import 'package:chefhub/dados/receitas_exemplo.dart';
import 'package:chefhub/widgets/cartao_receita.dart';
import 'package:flutter/material.dart';

class ResultadosPesquisa extends StatelessWidget {
  const ResultadosPesquisa({super.key, required this.termo});

  // Texto digitado na tela inicial
  final String termo;

  @override
  Widget build(BuildContext context) {
    final resultados = pesquisarReceitas(termo);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultados da pesquisa'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Você pesquisou por: "$termo"',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text('${resultados.length} receita(s) encontrada(s)'),
            const SizedBox(height: 20),
            Expanded(
              child: resultados.isEmpty
                  ? const _NenhumResultado()
                  : ListView(
                      children: [
                        for (final receita in resultados)
                          CartaoReceita(receita: receita),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NenhumResultado extends StatelessWidget {
  const _NenhumResultado();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.search_off, size: 60, color: Colors.grey),
          const SizedBox(height: 10),
          const Text('Nenhuma receita encontrada.'),
          const SizedBox(height: 20),
          // Navegação: volta para a tela inicial para pesquisar de novo
          OutlinedButton(
            child: const Text('Nova pesquisa'),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
