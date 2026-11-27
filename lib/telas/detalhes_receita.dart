import 'package:chefhub/modelos/receita.dart';
import 'package:chefhub/widgets/botao_favorito.dart';
import 'package:flutter/material.dart';


class DetalhesReceita extends StatelessWidget {
  const DetalhesReceita({super.key, required this.receita});

  // Receita recebida da tela anterior
  final Receita receita;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(receita.nome),
        actions: [BotaoFavorito(receita: receita)],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (receita.imagem != null)
              Image.network(
                receita.imagem!,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, erro, pilha) => const SizedBox.shrink(),
              ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Informações rápidas (só aparecem se a API mandou)
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (receita.cozinha != null)
                        _Info(Icons.public, receita.cozinha!),
                      if (receita.tempoTotal != null)
                        _Info(Icons.timer, '${receita.tempoTotal} min'),
                      if (receita.porcoes != null)
                        _Info(Icons.people, '${receita.porcoes} porções'),
                      if (receita.dificuldade != null)
                        _Info(Icons.signal_cellular_alt, receita.dificuldade!),
                      if (receita.nota != null)
                        _Info(Icons.star, receita.nota!.toStringAsFixed(1)),
                    ],
                  ),
                  const SizedBox(height: 25),

                  const Text(
                    'Ingredientes',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  for (final ingrediente in receita.ingredientes)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text('• $ingrediente'),
                    ),
                  const SizedBox(height: 25),

                  const Text(
                    'Modo de preparo',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  if (receita.modoPreparo.isEmpty)
                    const Text('Modo de preparo indisponível.'),
                  for (var i = 0; i < receita.modoPreparo.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text('${i + 1}. ${receita.modoPreparo[i]}'),
                    ),
                  const SizedBox(height: 30),

                  Row(
                    children: [
                      Expanded(
                        // Navegação: volta para a tela anterior
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Voltar'),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        // Navegação: fecha todas as telas e volta ao início
                        child: FilledButton.icon(
                          icon: const Icon(Icons.home),
                          label: const Text('Início'),
                          onPressed: () {
                            Navigator.popUntil(context, (rota) => rota.isFirst);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info(this.icone, this.texto);

  final IconData icone;
  final String texto;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icone, size: 18),
      label: Text(texto),
    );
  }
}
