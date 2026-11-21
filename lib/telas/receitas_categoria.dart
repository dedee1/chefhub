import 'package:chefhub/dados/receitas_exemplo.dart';
import 'package:chefhub/modelos/receita.dart';
import 'package:chefhub/widgets/cartao_receita.dart';
import 'package:flutter/material.dart';

class ReceitasCategoria extends StatelessWidget {
  const ReceitasCategoria({super.key, required this.categoria});

  // Categoria escolhida na tela inicial
  final Categoria categoria;

  @override
  Widget build(BuildContext context) {
    final lista = receitasDaCategoria(categoria);

    return Scaffold(
      appBar: AppBar(
        title: Text(categoria.nome),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(categoria.icone, size: 30),
                const SizedBox(width: 10),
                Text(
                  'Receitas de ${categoria.nome}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: lista.isEmpty
                  ? const Center(
                      child: Text('Ainda não há receitas nesta categoria.'),
                    )
                  : ListView(
                      children: [
                        for (final receita in lista)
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
