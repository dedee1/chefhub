import 'package:chefhub/modelos/receita.dart';
import 'package:chefhub/servicos/api_receitas.dart';
import 'package:chefhub/widgets/lista_receitas_futura.dart';
import 'package:flutter/material.dart';

class ResultadosPesquisa extends StatefulWidget {
  const ResultadosPesquisa({super.key, required this.termo});

  // Texto digitado na tela inicial
  final String termo;

  @override
  State<ResultadosPesquisa> createState() => _ResultadosPesquisaState();
}

class _ResultadosPesquisaState extends State<ResultadosPesquisa> {
  // Pesquisa remota disparada uma única vez, ao abrir a tela
  late Future<List<Receita>> _resultados;

  @override
  void initState() {
    super.initState();
    _resultados = apiReceitas.pesquisar(widget.termo);
  }

  @override
  Widget build(BuildContext context) {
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
              'Você pesquisou por: "${widget.termo}"',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListaReceitasFutura(
                futuro: _resultados,
                mensagemVazia:
                    'Nenhuma receita encontrada para "${widget.termo}".',
                aoTentarNovamente: () {
                  setState(() {
                    _resultados = apiReceitas.pesquisar(widget.termo);
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
