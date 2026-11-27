import 'package:chefhub/modelos/receita.dart';
import 'package:chefhub/servicos/favoritos.dart';
import 'package:flutter/material.dart';

// Coração usado no cartão e nos detalhes.
// Escuta a fonte única `favoritos`, então fica igual em todas as telas.
class BotaoFavorito extends StatelessWidget {
  const BotaoFavorito({super.key, required this.receita});

  final Receita receita;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: favoritos,
      builder: (context, _) {
        final ehFavorita = favoritos.contem(receita);
        return IconButton(
          tooltip:
              ehFavorita ? 'Remover dos favoritos' : 'Adicionar aos favoritos',
          icon: Icon(ehFavorita ? Icons.favorite : Icons.favorite_border),
          onPressed: () => favoritos.alternar(receita),
        );
      },
    );
  }
}
