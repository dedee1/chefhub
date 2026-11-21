import 'package:chefhub/dados/receitas_exemplo.dart';
import 'package:chefhub/telas/receitas_categoria.dart';
import 'package:chefhub/telas/resultados_pesquisa.dart';
import 'package:chefhub/widgets/cartao_receita.dart';
import 'package:flutter/material.dart';

class PaginaInicial extends StatefulWidget {
  const PaginaInicial({super.key});

  @override
  State<PaginaInicial> createState() => _PaginaInicialState();
}

class _PaginaInicialState extends State<PaginaInicial> {
  final TextEditingController _controladorPesquisa = TextEditingController();
  String? _mensagemErro;

  void _pesquisarReceita() {
    final termo = _controladorPesquisa.text.trim();

    if (termo.isEmpty) {
      setState(() {
        _mensagemErro = 'Digite o nome de uma receita para pesquisar.';
      });
      return;
    }

    setState(() {
      _mensagemErro = null;
    });

    // Navegação: Início -> Resultados da pesquisa
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResultadosPesquisa(termo: termo),
      ),
    );
  }

  @override
  void dispose() {
    _controladorPesquisa.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ChefHub'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Bem-vindo ao ChefHub!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text('Encontre receitas deliciosas para o seu dia a dia.'),
            const SizedBox(height: 30),

            // ---------- Pesquisa ----------
            const Text(
              'Pesquisar receita',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _controladorPesquisa,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _pesquisarReceita(),
              decoration: InputDecoration(
                labelText: 'Nome da receita',
                hintText: 'Ex.: Bolo de chocolate',
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                errorText: _mensagemErro,
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: _pesquisarReceita,
              icon: const Icon(Icons.search),
              label: const Text('Pesquisar'),
            ),
            const SizedBox(height: 30),

            // ---------- Categorias ----------
            const Text(
              'Categorias',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final categoria in categorias)
                  ActionChip(
                    avatar: Icon(categoria.icone),
                    label: Text(categoria.nome),
                    // Navegação: Início -> Receitas da categoria
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ReceitasCategoria(categoria: categoria),
                        ),
                      );
                    },
                  ),
              ],
            ),
            const SizedBox(height: 30),

            // ---------- Destaques ----------
            const Text(
              'Receitas em destaque',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            // Cada cartão leva para os detalhes da receita
            for (final receita in receitasEmDestaque())
              CartaoReceita(receita: receita),
          ],
        ),
      ),
    );
  }
}
