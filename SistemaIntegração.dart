import 'dart:io';

class Produto {
  int id;
  String nome;
  int quantidade;
  double preco;
  String corredor;
  String prateleira;

  Produto(this.id, this.nome, this.quantidade, this.preco, this.corredor, this.prateleira);

  double get valorTotal => quantidade * preco;
}

List<Produto> estoque = [];
int contadorId = 1;

List<String> menu = [
  "Adicionar Produto",
  "Listar Produtos",
  "Buscar Produto",
  "Remover Produto",
  "Atualizar Quantidade",
  "Exportar para Excel",
  "Sair"
];

int selecionado = 0;

void main() {
  stdin.echoMode = false;
  stdin.lineMode = false;

  while (true) {
    desenharMenu();
    var tecla = stdin.readByteSync();

    if (tecla == 27) {
      stdin.readByteSync();
      int direcao = stdin.readByteSync();

      if (direcao == 65 && selecionado > 0) selecionado--;
      if (direcao == 66 && selecionado < menu.length - 1) selecionado++;
    }

    if (tecla == 13) executarOpcao();
  }
}

void desenharMenu() {
  limparTela();

  print("╔══════════════════════════════════════╗");
  print("║        📦 DASHBOARD ESTOQUE          ║");
  print("╚══════════════════════════════════════╝");

  print("\nProdutos cadastrados: ${estoque.length}\n");

  for (int i = 0; i < menu.length; i++) {
    if (i == selecionado) {
      print("➤ ${menu[i]}");
    } else {
      print("  ${menu[i]}");
    }
  }

  print("\nUse ↑ ↓ para navegar e ENTER para selecionar");
}

void executarOpcao() {
  switch (selecionado) {
    case 0:
      adicionarProduto();
      break;
    case 1:
      listarProdutos();
      break;
    case 2:
      buscarProduto();
      break;
    case 3:
      removerProduto();
      break;
    case 4:
      atualizarQuantidade();
      break;
    case 5:
      exportarExcel();
      break;
    case 6:
      sair();
      break;
  }
}

void adicionarProduto() {
  restaurarTerminal();
  limparTela();

  print("Adicionar Produto\n");

  stdout.write("Nome: ");
  String nome = stdin.readLineSync()!;

  stdout.write("Quantidade: ");
  int qtd = int.parse(stdin.readLineSync()!);

  stdout.write("Preço: ");
  double preco = double.parse(stdin.readLineSync()!);

  stdout.write("Corredor: ");
  String corredor = stdin.readLineSync()!;

  stdout.write("Prateleira: ");
  String prateleira = stdin.readLineSync()!;

  estoque.add(Produto(contadorId++, nome, qtd, preco, corredor, prateleira));

  print("\n Produto adicionado!");
  pausar();
  ativarTerminal();
}

void listarProdutos() {
  restaurarTerminal();
  limparTela();

  if (estoque.isEmpty) {
    print("Estoque vazio");
    pausar();
    ativarTerminal();
    return;
  }

  print("════════════════════════════════════════════════════════════════════════════════════");
  print("ID | PRODUTO             | QTD | PREÇO     | LOCAL      | TOTAL      | STATUS");
  print("════════════════════════════════════════════════════════════════════════════════════");

  double valorTotalEstoque = 0;

  for (var p in estoque) {
    String local = "${p.corredor}-${p.prateleira}";
    String status = p.quantidade <= 5 ? "⚠ BAIXO" : "OK";

    valorTotalEstoque += p.valorTotal;

    print(
        "${p.id.toString().padRight(2)} | "
        "${p.nome.padRight(18)} | "
        "${p.quantidade.toString().padRight(3)} | "
        "R\$${p.preco.toStringAsFixed(2).padRight(7)} | "
        "${local.padRight(10)} | "
        "R\$${p.valorTotal.toStringAsFixed(2).padRight(8)} | "
        "$status");
  }

  print("════════════════════════════════════════════════════════════════════════════════════");

  print("\nVALOR TOTAL DO ESTOQUE: R\$ ${valorTotalEstoque.toStringAsFixed(2)}");

  pausar();
  ativarTerminal();
}

void buscarProduto() {
  restaurarTerminal();
  limparTela();

  stdout.write("Buscar produto: ");
  String busca = stdin.readLineSync()!.toLowerCase();

  print("");

  for (var p in estoque) {
    if (p.nome.toLowerCase().contains(busca)) {
      print("${p.id} | ${p.nome} | Qtd:${p.quantidade} | R\$${p.preco}");
    }
  }

  pausar();
  ativarTerminal();
}

void removerProduto() {
  listarProdutos();

  stdout.write("\nID para remover: ");
  int id = int.parse(stdin.readLineSync()!);

  estoque.removeWhere((p) => p.id == id);

  print("Produto removido!");
  pausar();
  ativarTerminal();
}

void atualizarQuantidade() {
  listarProdutos();

  stdout.write("\nID do produto: ");
  int id = int.parse(stdin.readLineSync()!);

  for (var p in estoque) {
    if (p.id == id) {
      stdout.write("Nova quantidade: ");
      p.quantidade = int.parse(stdin.readLineSync()!);
    }
  }

  print("Quantidade atualizada!");
  pausar();
  ativarTerminal();
}

void exportarExcel() {
  File arquivo = File("estoque_excel.csv");

  String conteudo =
      "ID,Produto,Quantidade,Preco,Corredor,Prateleira,ValorTotal\n";

  for (var p in estoque) {
    conteudo +=
        "${p.id},${p.nome},${p.quantidade},${p.preco},${p.corredor},${p.prateleira},${p.valorTotal}\n";
  }

  arquivo.writeAsStringSync(conteudo);

  restaurarTerminal();
  print("📊 Arquivo exportado para Excel: estoque_excel.csv");
  pausar();
  ativarTerminal();
}

void sair() {
  restaurarTerminal();
  limparTela();
  exit(0);
}

void limparTela() {
  stdout.write("\x1B[2J\x1B[0;0H");
}

void pausar() {
  stdout.write("\nPressione ENTER...");
  stdin.readLineSync();
}

void ativarTerminal() {
  stdin.echoMode = false;
  stdin.lineMode = false;
}

void restaurarTerminal() {
  stdin.echoMode = true;
  stdin.lineMode = true;
}