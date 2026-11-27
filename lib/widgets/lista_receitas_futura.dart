import 'package:chefhub/modelos/receita.dart';
import 'package:chefhub/widgets/cartao_receita.dart';
import 'package:flutter/material.dart';

// Mostra o resultado de uma consulta à API, igual ao Mural da Aula 05:
// carregando -> erro (com "Tentar novamente") -> vazio -> lista.
//
// IMPORTANTE: o Future vem pronto da tela (criado no initState ou no botão),
// nunca é criado aqui dentro do build. Assim, redesenhar a tela NÃO dispara
// outra requisição.
class ListaReceitasFutura extends StatelessWidget {
  const ListaReceitasFutura({
    super.key,
    required this.futuro,
    required this.aoTentarNovamente,
    this.mensagemVazia = 'Nenhuma receita encontrada.',
    this.rolavel = true,
  });

  final Future<List<Receita>> futuro;
  final VoidCallback aoTentarNovamente;
  final String mensagemVazia;

  // false quando a lista fica dentro de outra área rolável (tela inicial)
  final bool rolavel;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Receita>>(
      future: futuro,
      builder: (context, estado) {
        // Carregando: o botão "Tentar novamente" nem aparece,
        // então não dá para iniciar uma segunda consulta ao mesmo tempo.
        if (estado.connectionState != ConnectionState.done) {
          return const Padding(
            padding: EdgeInsets.all(30),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (estado.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.wifi_off, size: 50, color: Colors.grey),
                  const SizedBox(height: 10),
                  const Text('Não foi possível carregar as receitas.'),
                  const SizedBox(height: 5),
                  Text(
                    '${estado.error}',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 15),
                  FilledButton(
                    onPressed: aoTentarNovamente,
                    child: const Text('Tentar novamente'),
                  ),
                ],
              ),
            ),
          );
        }

        final itens = estado.data ?? <Receita>[];
        if (itens.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Center(child: Text(mensagemVazia)),
          );
        }

        if (!rolavel) {
          return Column(
            children: [
              for (final receita in itens) CartaoReceita(receita: receita),
            ],
          );
        }

        return ListView.builder(
          itemCount: itens.length,
          itemBuilder: (_, i) => CartaoReceita(receita: itens[i]),
        );
      },
    );
  }
}
