# 📦 Dashboard Estoque

Sistema de gerenciamento de estoque via terminal, desenvolvido em **Dart**, com navegação interativa por teclado e interface visual em ASCII.

---

## ✨ Funcionalidades

- **Adicionar Produto** — Cadastra nome, quantidade, preço e localização (corredor/prateleira)
- **Listar Produtos** — Exibe tabela completa com status de estoque baixo e valor total
- **Buscar Produto** — Pesquisa por nome (case-insensitive)
- **Remover Produto** — Remove pelo ID
- **Atualizar Quantidade** — Edita a quantidade de um produto existente
- **Exportar para CSV** — Gera arquivo `estoque_excel.csv` compatível com Excel

---

## 🖥️ Interface

Navegação 100% por teclado — sem necessidade de digitar números de menu:

```
╔══════════════════════════════════════╗
║        📦 DASHBOARD ESTOQUE          ║
╚══════════════════════════════════════╝

Produtos cadastrados: 3

➤ Adicionar Produto
  Listar Produtos
  Buscar Produto
  ...

Use ↑ ↓ para navegar e ENTER para selecionar
```

---

## 🚀 Como executar

### Pré-requisitos

- [Dart SDK](https://dart.dev/get-dart) instalado (`dart --version`)

### Compilando para executável

```bash
dart compile exe main.dart -o estoque
./estoque
```

---

---

## 📊 Exportação CSV

Ao selecionar **Exportar para Excel**, o arquivo `estoque_excel.csv` é gerado no diretório atual com o seguinte formato:

```
ID,Produto,Quantidade,Preco,Corredor,Prateleira,ValorTotal
1,Arroz,50,8.99,A,1,449.50
2,Feijão,30,6.50,A,2,195.00
```

O arquivo pode ser aberto diretamente no Excel, Google Sheets ou LibreOffice Calc.

---

## ⚠️ Alertas de estoque

Produtos com **quantidade igual ou inferior a 5** unidades são sinalizados automaticamente com `⚠ BAIXO` na listagem.

---

## 🛠️ Tecnologias

- [Dart](https://dart.dev/) — linguagem principal
- `dart:io` — manipulação de terminal e arquivos

---
