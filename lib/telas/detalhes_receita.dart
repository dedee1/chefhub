import 'package:chefhub/modelos/receita.dart';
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
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.category),
                const SizedBox(width: 8),
                Text(receita.categoria),
                const SizedBox(width: 20),
                const Icon(Icons.timer),
                const SizedBox(width: 8),
                Text(receita.tempoPreparo),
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
            // '??' -> se não houver modo de preparo, mostra o texto padrão
            Text(receita.modoPreparo ?? 'Modo de preparo indisponível.'),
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
                  // Navegação: fecha todas as telas e volta para o início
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
    );
  }
}
