import 'dart:io';

void main() {
  List<String> carrinho = [];
  List<double> precos = [];
  int totalVendas = 0;
  double valorTotalVendas = 0.0;

  print("=== BEM VINDO AO AUTOATENDIMENTO DO CUIDAPET ===\n");

  while (true) {
    print("Digite seu nome (ou 'cuidapetrestrito' para área do funcionário):");
    String nome = stdin.readLineSync()?.trim() ?? "";

    if (nome.toLowerCase() == "cuidapetrestrito") {
      areaRestrita(totalVendas, valorTotalVendas);
      continue;
    }

    // Menu do cliente
    bool continuarNoSistema = menuPrincipal(nome, carrinho, precos, (double valorVenda) {
      if (valorVenda > 0) {
        totalVendas++;
        valorTotalVendas += valorVenda;
      }
    });

    // Limpa o carrinho após cada cliente
    carrinho.clear();
    precos.clear();

    if (!continuarNoSistema) {
      break; // Usuário escolheu sair do sistema
    }
  }

  // Relatório final ao encerrar o programa
  print("\n=== RELATÓRIO FINAL DO DIA ===");
  print("Total de vendas realizadas: $totalVendas");
  print("Valor total das vendas: R\$ ${valorTotalVendas.toStringAsFixed(2)}");
  print("Sistema encerrado.");
}

// Retorna 'false' quando o usuário escolher sair (opção 0)
bool menuPrincipal(String nome, List<String> carrinho, List<double> precos, Function(double) registrarVenda) {
  while (true) {
    print("\n=== MENU PRINCIPAL ===");
    print("Olá, $nome!");
    print("1 - Ver promoções");
    print("2 - Solicitar serviço");
    print("3 - Listar carrinho de compra");
    print("4 - Finalizar carrinho de compra");
    print("0 - Sair");
    stdout.write("Digite sua opção desejada: ");

    String opcao = stdin.readLineSync()?.trim() ?? "";

    switch (opcao) {
      case "1":
        verPromocoes(carrinho, precos);
        break;
      case "2":
        solicitarServico(carrinho, precos);
        break;
      case "3":
        listarCarrinho(carrinho, precos);
        break;
      case "4":
        double valorVenda = finalizarCarrinho(carrinho, precos, nome);
        registrarVenda(valorVenda);
        return true;                  // Continua atendendo outros clientes
      case "0":
        print("Obrigado, $nome! Volte sempre.");
        return false;                 // Sai do sistema
      default:
        print("Opção inválida! Tente novamente.");
    }
  }
}

void verPromocoes(List<String> carrinho, List<double> precos) {
  while (true) {
    print("\n=== PROMOÇÕES ===");
    print("101 - Ração Royal Canin Indoor 7,5kg - R\$ 290,00");
    print("102 - Ração Royal Canin Sterilised - R\$ 492,00");
    print("103 - Bifinho Keldog - R\$ 23,92");
    print("104 - Fraldas Descartáveis 12 Unidades - R\$ 38,61");
    print("8 - Adicionar ao carrinho");
    print("0 - Voltar");

    String opcao = stdin.readLineSync()?.trim() ?? "";

    if (opcao == "0") break;
    if (opcao == "8") {
      adicionarProduto(carrinho, precos);
    }
  }
}

void solicitarServico(List<String> carrinho, List<double> precos) {
  while (true) {
    print("\n=== SERVIÇOS ===");
    print("201 - Banho e tosa - R\$ 55,99");
    print("202 - Tosa higiênica - R\$ 12,99");
    print("203 - Hidratação dos pelos - R\$ 20,99");
    print("8 - Adicionar ao carrinho");
    print("0 - Voltar");

    String opcao = stdin.readLineSync()?.trim() ?? "";

    if (opcao == "0") break;
    if (opcao == "8") {
      adicionarProduto(carrinho, precos);
    }
  }
}

void adicionarProduto(List<String> carrinho, List<double> precos) {
  if (carrinho.length >= 3) {
    print("Carrinho cheio! Máximo de 3 produtos/serviços.");
    return;
  }

  print("Digite o código do produto/serviço:");
  String codigo = stdin.readLineSync()?.trim() ?? "";

  String nomeItem = "";
  double precoItem = 0.0;

  switch (codigo) {
    case "101":
      nomeItem = "Ração Royal Canin Indoor 7,5kg";
      precoItem = 290.00;
      break;
    case "102":
      nomeItem = "Ração Royal Canin Sterilised";
      precoItem = 492.00;
      break;
    case "103":
      nomeItem = "Bifinho Keldog";
      precoItem = 23.92;
      break;
    case "104":
      nomeItem = "Fraldas Descartáveis";
      precoItem = 38.61;
      break;
    case "201":
      nomeItem = "Banho e tosa";
      precoItem = 55.99;
      break;
    case "202":
      nomeItem = "Tosa higiênica";
      precoItem = 12.99;
      break;
    case "203":
      nomeItem = "Hidratação dos pelos";
      precoItem = 20.99;
      break;
    default:
      print("Código inválido!");
      return;
  }

  carrinho.add(nomeItem);
  precos.add(precoItem);
  print("Item adicionado com sucesso!");
}

void listarCarrinho(List<String> carrinho, List<double> precos) {
  if (carrinho.isEmpty) {
    print("Carrinho vazio!");
    return;
  }

  print("\n=== ITENS NO CARRINHO ===");
  for (int i = 0; i < carrinho.length; i++) {
    print("${carrinho[i]} - R\$ ${precos[i].toStringAsFixed(2)}");
  }
  double total = precos.fold(0.0, (sum, p) => sum + p);
  print("Total atual: R\$ ${total.toStringAsFixed(2)}");
}

// Retorna o valor da venda finalizada (ou 0 se não finalizou)
double finalizarCarrinho(List<String> carrinho, List<double> precos, String nome) {
  if (carrinho.isEmpty) {
    print("Carrinho vazio! Não é possível finalizar.");
    return 0.0;
  }

  double total = precos.fold(0.0, (sum, preco) => sum + preco);

  print("\nForma de pagamento (D - Dinheiro / C - Cartão): ");
  String pagamento = stdin.readLineSync()?.trim().toUpperCase() ?? "C";

  if (pagamento == "D") {
    total *= 0.9;
    print("Desconto de 10% aplicado (Dinheiro)!");
  } else {
    print("Pagamento via Cartão.");
  }

  print("Valor final: R\$ ${total.toStringAsFixed(2)}");
  print("Compra finalizada com sucesso! Obrigado, $nome!");

  return total; // Retorna o valor da venda
}

void areaRestrita(int totalVendas, double valorTotalVendas) {
  print("\n=== ÁREA RESTRITA - FUNCIONÁRIO ===");

  print("Digite o nome do cliente:");
  String nomeCliente = stdin.readLineSync()?.trim() ?? "Cliente";

  print("Digite o valor gasto na loja:");
  double valor = double.tryParse(stdin.readLineSync() ?? "0") ?? 0.0;

  if (valor <= 0) {
    print("Valor inválido.");
    return;
  }

  print("Forma de pagamento (D - Dinheiro / C - Cartão):");
  String pagamento = stdin.readLineSync()?.trim().toUpperCase() ?? "C";

  if (pagamento == "D") {
    valor *= 0.9;
    print("Desconto de 10% aplicado!");
  }

  print("Valor final: R\$ ${valor.toStringAsFixed(2)}");
  print("Venda registrada para $nomeCliente!");
}