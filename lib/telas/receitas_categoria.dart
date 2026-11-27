import 'package:chefhub/modelos/categoria.dart';
import 'package:chefhub/modelos/receita.dart';
import 'package:chefhub/servicos/api_receitas.dart';
import 'package:chefhub/widgets/lista_receitas_futura.dart';
import 'package:flutter/material.dart';

class ReceitasCategoria extends StatefulWidget {
  const ReceitasCategoria({super.key, required this.categoria});

  // Categoria escolhida na tela inicial
  final Categoria categoria;

  @override
  State<ReceitasCategoria> createState() => _ReceitasCategoriaState();
}

class _ReceitasCategoriaState extends State<ReceitasCategoria> {
  // Consulta remota disparada uma única vez, ao abrir a tela
  late Future<List<Receita>> _receitas;

  @override
  void initState() {
    super.initState();
    _receitas = apiReceitas.porTipoDeRefeicao(widget.categoria.tipoApi);
  }

  @override
  Widget build(BuildContext context) {
    final categoria = widget.categoria;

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
              child: ListaReceitasFutura(
                futuro: _receitas,
                mensagemVazia: 'Ainda não há receitas nesta categoria.',
                aoTentarNovamente: () {
                  setState(() {
                    _receitas =
                        apiReceitas.porTipoDeRefeicao(categoria.tipoApi);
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
