# 🐶 Cuidapet - Sistema de Autoatendimento

Sistema de autoatendimento para pet shop desenvolvido em Dart para console. Projeto desenvolvido durante o curso de Programação Orientada a Objetos.

## 📋 Descrição

O **Cuidapet** é um sistema interativo de terminal que permite que clientes realizem compras de forma autônoma, adicionando produtos e serviços ao carrinho, escolhendo forma de pagamento e finalizando a compra. O sistema também possui uma área restrita para funcionários, onde é possível visualizar o relatório de vendas do dia e registrar vendas manuais.

## ✨ Funcionalidades

### 👤 Área do Cliente
- Cadastro rápido pelo nome
- Visualização de promoções (produtos)
- Visualização de serviços disponíveis
- Carrinho de compras com limite de **3 itens**
- Finalização de compra com duas formas de pagamento:
  - **Dinheiro** (10% de desconto)
  - **Cartão**
- Feedback amigável durante toda a experiência

### 🔐 Área do Funcionário
- Acesso protegido por senha: `cuidapetrestrito`
- Visualização do resumo de vendas do dia
- Registro de vendas manuais
- Histórico completo de todas as vendas

### 📊 Relatório
- Total de vendas realizadas
- Faturamento total do dia
- Histórico detalhado de cada venda

## 🚀 Como Executar

### Pré-requisitos
- Ter o **Dart SDK** instalado

### Passos

1. Clone o repositório ou baixe o arquivo `Cuidapet.dart`
2. Abra o terminal na pasta do projeto
3. Execute o comando:

```bash
dart run Cuidapet.dart
