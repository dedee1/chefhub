import 'package:chefhub/modelos/receita.dart';
import 'package:chefhub/telas/detalhes_receita.dart';
import 'package:chefhub/widgets/botao_favorito.dart';
import 'package:flutter/material.dart';

// Cartão reutilizado em todas as listas. Ao tocar, abre os detalhes.
class CartaoReceita extends StatelessWidget {
  const CartaoReceita({super.key, required this.receita});

  final Receita receita;

  @override
  Widget build(BuildContext context) {
    final informacoes = [
      if (receita.cozinha != null) receita.cozinha!,
      if (receita.tempoTotal != null) '${receita.tempoTotal} min',
    ];

    return Card(
      color: Colors.orange.shade100,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: _Miniatura(url: receita.imagem),
        title: Text(receita.nome),
        subtitle: Text(informacoes.join(' • ')),
        trailing: BotaoFavorito(receita: receita),
        // Navegação: abre os detalhes passando o objeto completo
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

class _Miniatura extends StatelessWidget {
  const _Miniatura({required this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    const icone = Icon(Icons.restaurant, size: 40);
    if (url == null) return icone;

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        url!,
        width: 56,
        height: 56,
        fit: BoxFit.cover,
        // Se a imagem não carregar (sem internet etc.), mostra o ícone
        errorBuilder: (context, erro, pilha) => icone,
      ),
    );
  }
}
