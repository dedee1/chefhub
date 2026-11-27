import 'package:chefhub/servicos/favoritos.dart';
import 'package:chefhub/widgets/cartao_receita.dart';
import 'package:flutter/material.dart';

class TelaFavoritos extends StatelessWidget {
  const TelaFavoritos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus favoritos'),
      ),
      // Lê da fonte única: se desfavoritar aqui ou nos detalhes,
      // a lista se atualiza sozinha.
      body: ListenableBuilder(
        listenable: favoritos,
        builder: (context, _) {
          final lista = favoritos.lista;

          if (lista.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'Você ainda não favoritou nenhuma receita.\n'
                  'Toque no coração de uma receita para salvá-la aqui.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              for (final receita in lista) CartaoReceita(receita: receita),
            ],
          );
        },
      ),
    );
  }
}
