import 'dart:io';

void main() {
  SistemaAutoatendimento sistema = SistemaAutoatendimento();
  sistema.iniciar();
}


// CLASSE: Item (Produto ou Serviço)
class Item {
  final String codigo;
  final String nome;
  final double preco;

  Item({required this.codigo, required this.nome, required this.preco});

  @override
  String toString() => "$nome - R\$ ${preco.toStringAsFixed(2)}";
}

// CLASSE: Carrinho
class Carrinho {
  static const int capacidadeMaxima = 3;
  final List<Item> _itens = [];

  List<Item> get itens => List.unmodifiable(_itens);
  bool get estaVazio => _itens.isEmpty;
  bool get estaCheio => _itens.length >= capacidadeMaxima;

  double get total => _itens.fold(0.0, (soma, item) => soma + item.preco);

  bool adicionarItem(Item item) {
    if (estaCheio) {
      print("Carrinho cheio! Máximo de $capacidadeMaxima produtos/serviços.");
      return false;
    }
    _itens.add(item);
    print("'${item.nome}' adicionado ao carrinho com sucesso!");
    return true;
  }

  void listar() {
    if (estaVazio) {
      print("Carrinho vazio!");
      return;
    }
    print("\n=== ITENS NO CARRINHO ===");
    for (int i = 0; i < _itens.length; i++) {
      print("${i + 1}. ${_itens[i]}");
    }
    print("Total atual: R\$ ${total.toStringAsFixed(2)}");
  }

  void limpar() => _itens.clear();
}

// CLASSE: Venda
class Venda {
  final String nomeCliente;
  final List<Item> itens;
  final double valorFinal;
  final String formaPagamento;
  final DateTime dataHora;

  Venda({
    required this.nomeCliente,
    required this.itens,
    required this.valorFinal,
    required this.formaPagamento,
  }) : dataHora = DateTime.now();
}

// CLASSE: Relatorio
class Relatorio {
  final List<Venda> _vendas = [];

  int get totalVendas => _vendas.length;
  double get valorTotalVendas => _vendas.fold(0.0, (soma, v) => soma + v.valorFinal);

  void registrarVenda(Venda venda) => _vendas.add(venda);

  void exibirRelatorioFinal() {
    print("\n=== RELATÓRIO FINAL DO DIA ===");
    print("Total de vendas realizadas: $totalVendas");
    print("Valor total das vendas: R\$ ${valorTotalVendas.toStringAsFixed(2)}");
  }

  void exibirResumoFuncionario() {
    print("\n=== ÁREA RESTRITA - FUNCIONÁRIO ===");
    print("Vendas registradas hoje: $totalVendas");
    print("Faturamento total: R\$ ${valorTotalVendas.toStringAsFixed(2)}");
    if (_vendas.isNotEmpty) {
      print("\n--- Histórico de vendas ---");
      for (var v in _vendas) {
        print("• ${v.nomeCliente} | ${v.formaPagamento} | R\$ ${v.valorFinal.toStringAsFixed(2)}");
      }
    }
  }
}

// CLASSE: Catalogo
class Catalogo {
  static final Map<String, Item> _produtos = {
    "101": Item(codigo: "101", nome: "Ração Royal Canin Indoor 7,5kg", preco: 290.00),
    "102": Item(codigo: "102", nome: "Ração Royal Canin Sterilised", preco: 492.00),
    "103": Item(codigo: "103", nome: "Bifinho Keldog", preco: 23.92),
    "104": Item(codigo: "104", nome: "Fraldas Descartáveis 12 Unidades", preco: 38.61),
  };

  static final Map<String, Item> _servicos = {
    "201": Item(codigo: "201", nome: "Banho e tosa", preco: 55.99),
    "202": Item(codigo: "202", nome: "Tosa higiênica", preco: 12.99),
    "203": Item(codigo: "203", nome: "Hidratação dos pelos", preco: 20.99),
  };

  static Item? buscarItem(String codigo) {
    return _produtos[codigo] ?? _servicos[codigo];
  }

  static void exibirPromocoes() {
    print("\n=== PROMOÇÕES ===");
    _produtos.forEach((codigo, item) => print("$codigo - $item"));
  }

  static void exibirServicos() {
    print("\n=== SERVIÇOS ===");
    _servicos.forEach((codigo, item) => print("$codigo - $item"));
  }
}

// CLASSE: Pagamento
class Pagamento {
  static const double descontoDinheiro = 0.10;

  static double calcularTotal(double valorBruto, String formaPagamento) {
    if (formaPagamento == "D") {
      double desconto = valorBruto * descontoDinheiro;
      print("Desconto de ${(descontoDinheiro * 100).toStringAsFixed(0)}% aplicado (Dinheiro)! (-R\$ ${desconto.toStringAsFixed(2)})");
      return valorBruto * (1 - descontoDinheiro);
    }
    print("Pagamento via Cartão.");
    return valorBruto;
  }

  static String solicitarFormaPagamento() {
    stdout.write("Forma de pagamento (D - Dinheiro / C - Cartão): ");
    return stdin.readLineSync()?.trim().toUpperCase() ?? "C";
  }
}

// CLASSE: Cliente
class Cliente {
  final String nome;
  final Carrinho carrinho;

  Cliente({required this.nome}) : carrinho = Carrinho();

  Venda? finalizarCompra() {
    if (carrinho.estaVazio) {
      print("Carrinho vazio! Não é possível finalizar.");
      return null;
    }

    carrinho.listar();

    String formaPagamento = Pagamento.solicitarFormaPagamento();
    double valorFinal = Pagamento.calcularTotal(carrinho.total, formaPagamento);
    String descricaoPagamento = formaPagamento == "D" ? "Dinheiro" : "Cartão";

    print("Valor final: R\$ ${valorFinal.toStringAsFixed(2)}");
    print("Compra finalizada com sucesso! Obrigado, $nome!");

    Venda venda = Venda(
      nomeCliente: nome,
      itens: List.from(carrinho.itens),
      valorFinal: valorFinal,
      formaPagamento: descricaoPagamento,
    );

    carrinho.limpar();
    return venda;
  }
}

// CLASSE: AtendimentoFuncionario
class AtendimentoFuncionario {
  final Relatorio relatorio;

  AtendimentoFuncionario({required this.relatorio});

  void iniciar() {
    relatorio.exibirResumoFuncionario();

    print("\nDeseja registrar uma venda manual? (S/N)");
    String resposta = stdin.readLineSync()?.trim().toUpperCase() ?? "N";
    if (resposta != "S") return;

    stdout.write("Digite o nome do cliente: ");
    String nomeCliente = stdin.readLineSync()?.trim() ?? "Cliente";

    stdout.write("Digite o valor da venda: R\$ ");
    double valor = double.tryParse(stdin.readLineSync() ?? "0") ?? 0.0;

    if (valor <= 0) {
      print("Valor inválido.");
      return;
    }

    String formaPagamento = Pagamento.solicitarFormaPagamento();
    double valorFinal = Pagamento.calcularTotal(valor, formaPagamento);
    String descricaoPagamento = formaPagamento == "D" ? "Dinheiro" : "Cartão";

    Venda venda = Venda(
      nomeCliente: nomeCliente,
      itens: [],
      valorFinal: valorFinal,
      formaPagamento: descricaoPagamento,
    );

    relatorio.registrarVenda(venda);
    print("Venda de R\$ ${valorFinal.toStringAsFixed(2)} registrada para $nomeCliente!");
  }
}

// CLASSE: SistemaAutoatendimento (principal)
class SistemaAutoatendimento {
  static const String senhaFuncionario = "cuidapetrestrito";
  final Relatorio relatorio = Relatorio();

  void iniciar() {
    print("=== BEM VINDO AO AUTOATENDIMENTO DO CUIDAPET ===\n");

    while (true) {
      stdout.write("Digite seu nome (ou '$senhaFuncionario' para área do funcionário): ");
      String entrada = stdin.readLineSync()?.trim() ?? "";

      if (entrada.toLowerCase() == senhaFuncionario) {
        AtendimentoFuncionario(relatorio: relatorio).iniciar();
        continue;
      }

      if (entrada.isEmpty) {
        print("Nome inválido. Tente novamente.");
        continue;
      }

      Cliente cliente = Cliente(nome: entrada);
      bool continuarSistema = _menuCliente(cliente);

      if (!continuarSistema) break;
    }

    relatorio.exibirRelatorioFinal();
    print("Sistema encerrado.");
  }

  bool _menuCliente(Cliente cliente) {
    while (true) {
      print("\n=== MENU PRINCIPAL ===");
      print("Olá, ${cliente.nome}!");
      print("1 - Ver promoções");
      print("2 - Solicitar serviço");
      print("3 - Listar carrinho");
      print("4 - Finalizar compra");
      print("0 - Sair do sistema");
      stdout.write("Opção: ");

      String opcao = stdin.readLineSync()?.trim() ?? "";

      switch (opcao) {
        case "1":
          _menuPromocoes(cliente.carrinho);
          break;
        case "2":
          _menuServicos(cliente.carrinho);
          break;
        case "3":
          cliente.carrinho.listar();
          break;
        case "4":
          Venda? venda = cliente.finalizarCompra();
          if (venda != null) relatorio.registrarVenda(venda);
          return true; // Próximo cliente
        case "0":
          print("Obrigado, ${cliente.nome}! Volte sempre.");
          return false; // Encerra o sistema
        default:
          print("Opção inválida! Tente novamente.");
      }
    }
  }

  void _menuPromocoes(Carrinho carrinho) {
    while (true) {
      Catalogo.exibirPromocoes();
      print("8 - Adicionar ao carrinho");
      print("0 - Voltar");
      stdout.write("Opção: ");

      String opcao = stdin.readLineSync()?.trim() ?? "";
      if (opcao == "0") break;
      if (opcao == "8") _adicionarAoCarrinho(carrinho);
    }
  }

  void _menuServicos(Carrinho carrinho) {
    while (true) {
      Catalogo.exibirServicos();
      print("8 - Adicionar ao carrinho");
      print("0 - Voltar");
      stdout.write("Opção: ");

      String opcao = stdin.readLineSync()?.trim() ?? "";
      if (opcao == "0") break;
      if (opcao == "8") _adicionarAoCarrinho(carrinho);
    }
  }

  void _adicionarAoCarrinho(Carrinho carrinho) {
    if (carrinho.estaCheio) {
      print("Carrinho cheio! Finalize ou remova itens antes de adicionar mais.");
      return;
    }
    stdout.write("Digite o código do produto/serviço: ");
    String codigo = stdin.readLineSync()?.trim() ?? "";
    Item? item = Catalogo.buscarItem(codigo);

    if (item == null) {
      print("Código inválido!");
    } else {
      carrinho.adicionarItem(item);
    }
  }
}
