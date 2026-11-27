import 'package:chefhub/dados/categorias.dart';
import 'package:chefhub/modelos/receita.dart';
import 'package:chefhub/servicos/api_receitas.dart';
import 'package:chefhub/servicos/favoritos.dart';
import 'package:chefhub/telas/receitas_categoria.dart';
import 'package:chefhub/telas/resultados_pesquisa.dart';
import 'package:chefhub/telas/tela_favoritos.dart';
import 'package:chefhub/widgets/lista_receitas_futura.dart';
import 'package:flutter/material.dart';

class PaginaInicial extends StatefulWidget {
  const PaginaInicial({super.key});

  @override
  State<PaginaInicial> createState() => _PaginaInicialState();
}

class _PaginaInicialState extends State<PaginaInicial> {
  final TextEditingController _controladorPesquisa = TextEditingController();
  String? _mensagemErro;

  // Consulta dos destaques: criada UMA vez no initState (igual à Aula 05).
  // Se fosse criada no build, cada setState faria outra requisição.
  late Future<List<Receita>> _destaques;

  // Evita abrir duas telas de resultado com toques repetidos no botão
  bool _pesquisaAberta = false;

  @override
  void initState() {
    super.initState();
    _destaques = apiReceitas.receitasEmDestaque();
  }

  void _recarregarDestaques() {
    setState(() {
      _destaques = apiReceitas.receitasEmDestaque();
    });
  }

  Future<void> _pesquisarReceita() async {
    if (_pesquisaAberta) return;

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

    // Navegação: Início -> Resultados da pesquisa.
    // O 'await' espera a tela de resultados ser fechada.
    _pesquisaAberta = true;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResultadosPesquisa(termo: termo),
      ),
    );
    _pesquisaAberta = false;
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
        actions: [
          // Navegação: Início -> Favoritos (com contador da fonte única)
          ListenableBuilder(
            listenable: favoritos,
            builder: (context, _) => IconButton(
              tooltip: 'Favoritos',
              icon: Badge(
                isLabelVisible: favoritos.quantidade > 0,
                label: Text('${favoritos.quantidade}'),
                child: const Icon(Icons.favorite),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TelaFavoritos()),
                );
              },
            ),
          ),
        ],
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

            // ---------- Pesquisa (remota) ----------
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
                labelText: 'Nome da receita (em inglês)',
                hintText: 'Ex.: pizza, chicken, cake',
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

            // ---------- Destaques (listagem remota) ----------
            const Text(
              'Receitas em destaque',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            ListaReceitasFutura(
              futuro: _destaques,
              aoTentarNovamente: _recarregarDestaques,
              rolavel: false,
            ),
          ],
        ),
      ),
    );
  }
}
