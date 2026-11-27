import 'package:chefhub/modelos/receita.dart';
import 'package:flutter/foundation.dart';

// FONTE ÚNICA DE VERDADE dos favoritos.
// Existe um só objeto (a variável `favoritos` lá embaixo), e todas as telas
// leem e alteram os favoritos por ele. Quando algo muda, notifyListeners()
// avisa as telas que estão escutando (ListenableBuilder) para se redesenharem.
// Os dados ficam só na memória: ao fechar o app, a lista é perdida.
class Favoritos extends ChangeNotifier {
  // Chave = id da receita, então a mesma receita nunca entra duas vezes
  final Map<int, Receita> _receitas = {};

  List<Receita> get lista => _receitas.values.toList();

  int get quantidade => _receitas.length;

  bool contem(Receita receita) => _receitas.containsKey(receita.id);

  // Adiciona se não for favorita; remove se já for
  void alternar(Receita receita) {
    if (contem(receita)) {
      _receitas.remove(receita.id);
    } else {
      _receitas[receita.id] = receita;
    }
    notifyListeners();
  }

  void limpar() {
    _receitas.clear();
    notifyListeners();
  }
}

final Favoritos favoritos = Favoritos();
