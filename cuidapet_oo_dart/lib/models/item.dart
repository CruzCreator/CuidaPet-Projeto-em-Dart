class Item {
  int codigo;
  String nome;
  double valor;
  String tipo;

  Item(this.codigo, this.nome, this.valor, this.tipo);

  void exibir() {
    print('Código $codigo - $nome - R\$ ${valor.toStringAsFixed(2)}');
  }
}
