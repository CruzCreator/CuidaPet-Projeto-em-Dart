import 'item.dart';

class Carrinho {
  List<Item> itens = [];
  int limite = 3;

  bool adicionarItem(Item item) {
    if (itens.length >= limite) {
      print('Seu carrinho de compras já está cheio.');
      return false;
    }

    itens.add(item);
    print('${item.nome} adicionado ao carrinho!');
    return true;
  }

  void listarItens() {
    print('\n========== CARRINHO ==========');

    if (itens.isEmpty) {
      print('Carrinho vazio.');
      return;
    }

    for (int i = 0; i < itens.length; i++) {
      print('${i + 1} - ${itens[i].nome} - R\$ ${itens[i].valor.toStringAsFixed(2)}');
    }

    print('Total: R\$ ${calcularTotal().toStringAsFixed(2)}');
  }

  double calcularTotal() {
    double total = 0;

    for (Item item in itens) {
      total += item.valor;
    }

    return total;
  }

  bool estaVazio() {
    return itens.isEmpty;
  }

  void limpar() {
    itens.clear();
  }
}
