import '../models/carrinho.dart';
import '../models/cliente.dart';
import '../models/item.dart';
import 'leitor.dart';

class SistemaCuidapet {
  List<Item> itensDisponiveis = [];
  int quantidadeVendas = 0;
  double valorTotalDia = 0;

  SistemaCuidapet() {
    carregarItens();
  }

  void carregarItens() {
    itensDisponiveis.add(Item(101, 'Ração Royal Canin Indoor Para Cães Adultos De Porte Mini De Ambientes Internos 7,5kg', 290.00, 'Produto'));
    itensDisponiveis.add(Item(102, 'Ração Royal Canin Sterilised para Gatos Adultos Castrados', 492.00, 'Produto'));
    itensDisponiveis.add(Item(103, 'Bifinho Keldog para Cães Porte Pequeno Sabor Carne e Cereais', 23.92, 'Produto'));
    itensDisponiveis.add(Item(104, 'Fraldas Descartáveis Super Secão para Cães Machos com 12 Unidades', 38.61, 'Produto'));
    itensDisponiveis.add(Item(201, 'Banho e tosa', 55.99, 'Serviço'));
    itensDisponiveis.add(Item(202, 'Tosa higienica', 12.99, 'Serviço'));
    itensDisponiveis.add(Item(203, 'Hidratação dos pelos', 20.99, 'Serviço'));
  }

  void iniciar() {
    bool sistemaAberto = true;

    while (sistemaAberto) {
      print('\n====================================');
      print('Bem vindo ao autoatendimento do Cuidapet');

      String nome = Leitor.lerTexto('Digite o nome do cliente: ');

      if (nome == 'cuidapetrestrito') {
        areaRestrita();
      } else {
        Cliente cliente = Cliente(nome);
        atenderCliente(cliente);
      }

      int opcao = Leitor.lerInteiro('\nDigite 0 para finalizar o sistema ou qualquer outro número para novo atendimento: ');

      if (opcao == 0) {
        sistemaAberto = false;
      }
    }

    exibirResumoDoDia();
  }

  void atenderCliente(Cliente cliente) {
    Carrinho carrinho = Carrinho();
    bool atendimentoAberto = true;

    while (atendimentoAberto) {
      print('\nOlá, ${cliente.nome}!');
      print('Opção 1 - Ver promoções');
      print('Opção 2 - Solicitar serviço');
      print('Opção 3 - Listar carrinho de compra');
      print('Opção 4 - Finalizar carrinho de compra');
      print('Opção 0 - Sair');

      int opcao = Leitor.lerInteiro('Digite sua opção desejada: ');

      switch (opcao) {
        case 1:
          menuPromocoes(carrinho);
          break;
        case 2:
          menuServicos(carrinho);
          break;
        case 3:
          carrinho.listarItens();
          break;
        case 4:
          bool finalizou = finalizarCarrinho(carrinho);
          if (finalizou) {
            atendimentoAberto = false;
          }
          break;
        case 0:
          atendimentoAberto = false;
          break;
        default:
          print('Opção inválida!');
      }
    }
  }

  void menuPromocoes(Carrinho carrinho) {
    bool voltar = false;

    while (!voltar) {
      print('\n========== PROMOÇÕES ==========');
      for (Item item in itensDisponiveis) {
        if (item.tipo == 'Produto') {
          item.exibir();
        }
      }
      print('8 - Adicionar ao carrinho de compras');
      print('0 - Voltar');

      int opcao = Leitor.lerInteiro('Digite sua opção: ');

      if (opcao == 0) {
        voltar = true;
      } else if (opcao == 8) {
        adicionarAoCarrinho(carrinho);
      } else {
        print('Opção inválida!');
      }
    }
  }

  void menuServicos(Carrinho carrinho) {
    bool voltar = false;

    while (!voltar) {
      print('\n========== SERVIÇOS ==========');
      for (Item item in itensDisponiveis) {
        if (item.tipo == 'Serviço') {
          item.exibir();
        }
      }
      print('8 - Adicionar ao carrinho de compras');
      print('0 - Voltar');

      int opcao = Leitor.lerInteiro('Digite sua opção: ');

      if (opcao == 0) {
        voltar = true;
      } else if (opcao == 8) {
        adicionarAoCarrinho(carrinho);
      } else {
        print('Opção inválida!');
      }
    }
  }

  void adicionarAoCarrinho(Carrinho carrinho) {
    int codigo = Leitor.lerInteiro('Digite o código do produto ou serviço: ');
    Item? itemEncontrado = buscarItemPorCodigo(codigo);

    if (itemEncontrado == null) {
      print('Código inválido!');
    } else {
      carrinho.adicionarItem(itemEncontrado);
    }
  }

  Item? buscarItemPorCodigo(int codigo) {
    for (Item item in itensDisponiveis) {
      if (item.codigo == codigo) {
        return item;
      }
    }

    return null;
  }

  bool finalizarCarrinho(Carrinho carrinho) {
    if (carrinho.estaVazio()) {
      print('Não é possível finalizar. O carrinho está vazio.');
      return false;
    }

    carrinho.listarItens();

    double total = carrinho.calcularTotal();
    String pagamento = Leitor.lerTexto('Digite a forma de pagamento, dinheiro ou cartão: ').toLowerCase();

    if (pagamento == 'dinheiro') {
      total = aplicarDescontoDinheiro(total);
      print('Desconto de 10% aplicado.');
    } else if (pagamento == 'cartão' || pagamento == 'cartao') {
      print('Pagamento no cartão selecionado.');
    } else {
      print('Forma de pagamento inválida!');
      return false;
    }

    quantidadeVendas++;
    valorTotalDia += total;

    print('Valor final a pagar: R\$ ${total.toStringAsFixed(2)}');
    print('Compra finalizada com sucesso!');

    carrinho.limpar();
    return true;
  }

  void areaRestrita() {
    print('\n========== ÁREA RESTRITA DOS FUNCIONÁRIOS ==========');

    String nomeCliente = Leitor.lerTexto('Digite o nome do cliente: ');
    double valorGasto = Leitor.lerDouble('Digite o valor gasto na loja: ');
    String pagamento = Leitor.lerTexto('Digite a forma de pagamento D - dinheiro ou C - cartão: ').toUpperCase();

    if (pagamento == 'D') {
      valorGasto = aplicarDescontoDinheiro(valorGasto);
      print('Desconto de 10% aplicado.');
    } else if (pagamento == 'C') {
      print('Pagamento no cartão selecionado.');
    } else {
      print('Forma de pagamento inválida! Venda não registrada.');
      return;
    }

    quantidadeVendas++;
    valorTotalDia += valorGasto;

    print('Cliente: $nomeCliente');
    print('Valor final a pagar: R\$ ${valorGasto.toStringAsFixed(2)}');
  }

  double aplicarDescontoDinheiro(double valor) {
    return valor - (valor * 0.10);
  }

  void exibirResumoDoDia() {
    print('\n========== RESUMO DO DIA ==========');
    print('Quantidade de vendas: $quantidadeVendas');
    print('Valor total das vendas do dia: R\$ ${valorTotalDia.toStringAsFixed(2)}');
    print('Sistema finalizado.');
  }
}
