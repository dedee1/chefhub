import 'package:chefhub/modelos/receita.dart';
import 'package:chefhub/telas/detalhes_receita.dart';
import 'package:flutter/material.dart';

// Cartão reutilizado na tela inicial, nos resultados da pesquisa
// e na lista por categoria. Ao tocar, abre os detalhes da receita.
class CartaoReceita extends StatelessWidget {
  const CartaoReceita({super.key, required this.receita});

  final Receita receita;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.orange.shade100,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const Icon(Icons.restaurant),
        title: Text(receita.nome),
        subtitle: Text('${receita.categoria} • ${receita.tempoPreparo}'),
        trailing: const Icon(Icons.chevron_right),
        // Navegação: abre a tela de detalhes passando a receita escolhida
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetalhesReceita(receita: receita),
            ),
          );
        },
      ),
    );
  }
}
