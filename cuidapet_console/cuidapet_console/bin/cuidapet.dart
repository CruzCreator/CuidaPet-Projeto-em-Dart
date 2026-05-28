import 'dart:io';

const int limiteCarrinho = 3;

void main() {
  int quantidadeVendas = 0;
  double valorTotalDia = 0;

  while (true) {
    print('\n====================================');
    print('Bem vindo ao autoatendimento do Cuidapet');
    stdout.write('Digite o nome do cliente: ');
    String nome = stdin.readLineSync() ?? '';

    if (nome.trim().isEmpty) {
      print('Nome invalido!');
      continue;
    }

    if (nome == 'cuidapetrestrito') {
      double venda = areaRestritaFuncionario();

      if (venda > 0) {
        quantidadeVendas++;
        valorTotalDia += venda;
      }

      continue;
    }

    List<String> carrinhoNomes = [];
    List<double> carrinhoValores = [];

    bool sairCliente = false;

    while (!sairCliente) {
      int opcao = mostrarMenuPrincipal(nome);

      switch (opcao) {
        case 1:
          menuPromocoes(carrinhoNomes, carrinhoValores);
          break;

        case 2:
          menuServicos(carrinhoNomes, carrinhoValores);
          break;

        case 3:
          listarCarrinho(carrinhoNomes, carrinhoValores);
          break;

        case 4:
          double valorFinal = finalizarCarrinho(carrinhoNomes, carrinhoValores);

          if (valorFinal > 0) {
            quantidadeVendas++;
            valorTotalDia += valorFinal;
            sairCliente = true;
          }
          break;

        case 0:
          sairCliente = true;
          break;

        default:
          print('Opcao invalida!');
      }
    }

    stdout.write('\nDeseja encerrar o sistema? Digite 0 para sair ou qualquer tecla para continuar: ');
    String resposta = stdin.readLineSync() ?? '';

    if (resposta == '0') {
      break;
    }
  }

  print('\n========== RESUMO DO DIA ==========');
  print('Quantidade de vendas: $quantidadeVendas');
  print('Valor total das vendas: R\$ ${valorTotalDia.toStringAsFixed(2)}');
  print('Sistema finalizado.');
}

int mostrarMenuPrincipal(String nome) {
  print('\nOla, $nome!');
  print('1 - Ver promocoes');
  print('2 - Solicitar servico');
  print('3 - Listar carrinho de compra');
  print('4 - Finalizar carrinho de compra');
  print('0 - Sair');

  stdout.write('Digite sua opcao desejada: ');
  return lerInteiro();
}

void menuPromocoes(List<String> nomes, List<double> valores) {
  while (true) {
    print('\n========== PROMOCOES ==========');
    print('Codigo 101 - Racao Royal Canin Indoor Para Caes Adultos De Porte Mini De Ambientes Internos 7,5kg - R\$ 290,00');
    print('Codigo 102 - Racao Royal Canin Sterilised para Gatos Adultos Castrados - R\$ 492,00');
    print('Codigo 103 - Bifinho Keldog para Caes Porte Pequeno Sabor Carne e Cereais - R\$ 23,92');
    print('Codigo 104 - Fraldas Descartaveis Super Secao para Caes Machos com 12 Unidades - R\$ 38,61');
    print('8 - Adicionar ao carrinho de compras');
    print('0 - Voltar');

    stdout.write('Digite sua opcao: ');
    int opcao = lerInteiro();

    if (opcao == 0) {
      return;
    } else if (opcao == 8) {
      adicionarProdutoAoCarrinho(nomes, valores);
    } else {
      print('Opcao invalida!');
    }
  }
}

void menuServicos(List<String> nomes, List<double> valores) {
  while (true) {
    print('\n========== SERVICOS ==========');
    print('Codigo 201 - Banho e tosa - R\$ 55,99');
    print('Codigo 202 - Tosa higienica - R\$ 12,99');
    print('Codigo 203 - Hidratacao dos pelos - R\$ 20,99');
    print('8 - Adicionar ao carrinho de compras');
    print('0 - Voltar');

    stdout.write('Digite sua opcao: ');
    int opcao = lerInteiro();

    if (opcao == 0) {
      return;
    } else if (opcao == 8) {
      adicionarProdutoAoCarrinho(nomes, valores);
    } else {
      print('Opcao invalida!');
    }
  }
}

void adicionarProdutoAoCarrinho(List<String> nomes, List<double> valores) {
  if (nomes.length >= limiteCarrinho) {
    print('Seu carrinho de compras ja esta cheio.');
    return;
  }

  stdout.write('Digite o codigo do produto ou servico: ');
  int codigo = lerInteiro();

  switch (codigo) {
    case 101:
      nomes.add('Racao Royal Canin Indoor 7,5kg');
      valores.add(290.00);
      print('Produto adicionado ao carrinho!');
      break;

    case 102:
      nomes.add('Racao Royal Canin Sterilised para Gatos Adultos Castrados');
      valores.add(492.00);
      print('Produto adicionado ao carrinho!');
      break;

    case 103:
      nomes.add('Bifinho Keldog para Caes Porte Pequeno');
      valores.add(23.92);
      print('Produto adicionado ao carrinho!');
      break;

    case 104:
      nomes.add('Fraldas Descartaveis Super Secao para Caes Machos');
      valores.add(38.61);
      print('Produto adicionado ao carrinho!');
      break;

    case 201:
      nomes.add('Banho e tosa');
      valores.add(55.99);
      print('Servico adicionado ao carrinho!');
      break;

    case 202:
      nomes.add('Tosa higienica');
      valores.add(12.99);
      print('Servico adicionado ao carrinho!');
      break;

    case 203:
      nomes.add('Hidratacao dos pelos');
      valores.add(20.99);
      print('Servico adicionado ao carrinho!');
      break;

    default:
      print('Codigo invalido!');
  }
}

void listarCarrinho(List<String> nomes, List<double> valores) {
  print('\n========== CARRINHO ==========');

  if (nomes.isEmpty) {
    print('Carrinho vazio.');
    return;
  }

  double total = 0;

  for (int i = 0; i < nomes.length; i++) {
    print('${i + 1} - ${nomes[i]} - R\$ ${valores[i].toStringAsFixed(2)}');
    total += valores[i];
  }

  print('Total: R\$ ${total.toStringAsFixed(2)}');
}

double finalizarCarrinho(List<String> nomes, List<double> valores) {
  if (nomes.isEmpty) {
    print('Nao e possivel finalizar. Carrinho vazio.');
    return 0;
  }

  listarCarrinho(nomes, valores);

  double total = calcularTotal(valores);

  stdout.write('Digite a forma de pagamento: dinheiro ou cartao: ');
  String pagamento = stdin.readLineSync() ?? '';
  pagamento = pagamento.toLowerCase();

  if (pagamento == 'dinheiro') {
    total = total - (total * 0.10);
    print('Desconto de 10% aplicado.');
  } else if (pagamento == 'cartao' || pagamento == 'cartão') {
    print('Pagamento no cartao selecionado.');
  } else {
    print('Forma de pagamento invalida!');
    return 0;
  }

  print('Valor final a pagar: R\$ ${total.toStringAsFixed(2)}');
  print('Compra finalizada com sucesso!');

  nomes.clear();
  valores.clear();

  return total;
}

double areaRestritaFuncionario() {
  print('\n========== AREA RESTRITA ==========');

  stdout.write('Digite o nome do cliente: ');
  String nomeCliente = stdin.readLineSync() ?? '';

  stdout.write('Digite o valor gasto na loja: ');
  double valor = lerDouble();

  stdout.write('Forma de pagamento D - dinheiro ou C - cartao: ');
  String pagamento = stdin.readLineSync() ?? '';
  pagamento = pagamento.toUpperCase();

  if (pagamento == 'D') {
    valor = valor - (valor * 0.10);
    print('Desconto de 10% aplicado.');
  } else if (pagamento == 'C') {
    print('Pagamento no cartao selecionado.');
  } else {
    print('Forma de pagamento invalida!');
    return 0;
  }

  print('Cliente: $nomeCliente');
  print('Valor final a pagar: R\$ ${valor.toStringAsFixed(2)}');

  return valor;
}

double calcularTotal(List<double> valores) {
  double total = 0;

  for (double valor in valores) {
    total += valor;
  }

  return total;
}

int lerInteiro() {
  String entrada = stdin.readLineSync() ?? '';
  int? numero = int.tryParse(entrada);

  while (numero == null) {
    stdout.write('Entrada invalida. Digite um numero: ');
    entrada = stdin.readLineSync() ?? '';
    numero = int.tryParse(entrada);
  }

  return numero;
}

double lerDouble() {
  String entrada = stdin.readLineSync() ?? '';
  entrada = entrada.replaceAll(',', '.');

  double? numero = double.tryParse(entrada);

  while (numero == null || numero < 0) {
    stdout.write('Entrada invalida. Digite um valor valido: ');
    entrada = stdin.readLineSync() ?? '';
    entrada = entrada.replaceAll(',', '.');
    numero = double.tryParse(entrada);
  }

  return numero;
}
