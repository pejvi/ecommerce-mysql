# 🛒 Projeto Banco de Dados E-commerce

Este projeto foi desenvolvido como parte do desafio de modelagem e implementação de um **banco de dados relacional** para um sistema de **E-commerce**, utilizando o **MySQL** e o **MySQL Workbench**.

O objetivo é criar um banco de dados completo que registre **clientes, pedidos, vendedores, produtos, pagamentos, fornecedores, estoque e entregas**, além de realizar consultas SQL para análise de dados.

---

## 📂 Estrutura do Projeto

O repositório contém os seguintes arquivos principais:

| Arquivo | Descrição |
|----------|------------|
| `ecommerce_db_script.sql` | Script completo de criação do banco de dados, tabelas e inserção de dados. |
| `consultas_ecommerce.sql` | Conjunto de consultas SQL (queries) utilizadas para análise e extração de informações. |
| `README.md` | Documento de descrição do projeto (este arquivo). |

---

## 🧱 Modelagem Lógica

O modelo lógico foi projetado para representar as principais entidades e relacionamentos de um sistema de e-commerce:

### Entidades Principais:
- **Cliente** – Cadastro de clientes (pessoa física ou jurídica)
- **Vendedor** – Registro dos vendedores que realizam as vendas
- **Fornecedor** – Empresas que fornecem produtos
- **Produto** – Itens comercializados no sistema
- **Estoque** – Controle de quantidade e localização dos produtos
- **Pedido** – Registro das compras realizadas pelos clientes
- **Pagamento** – Formas de pagamento e valores pagos
- **Entrega** – Status, código de rastreamento e datas de envio/entrega

### Relacionamentos Importantes:
- Um **cliente** pode fazer vários **pedidos**  
- Um **pedido** pertence a um **vendedor**  
- Um **produto** pertence a um **fornecedor**  
- Um **pedido** pode ter um ou mais **pagamentos**  
- Um **pedido** está vinculado a uma **entrega**

---

## 🧩 Funcionalidades Implementadas

- Criação completa do esquema do banco de dados (`CREATE DATABASE`, `CREATE TABLE`, `FOREIGN KEY`)
- Inserção de dados para testes (`INSERT INTO`)
- Consultas SQL para análises:
  - `SELECT`, `WHERE`, `ORDER BY`, `GROUP BY`, `HAVING`, `JOIN`
  - Geração de atributos derivados e cálculos com `AVG`, `COUNT`, `SUM`, `ROUND`
- Testes de relacionamentos entre entidades (clientes, produtos, pedidos, etc.)

---

## 🧠 Exemplos de Consultas Realizadas

Algumas das queries criadas no arquivo `consultas_ecommerce.sql`:

| Nº | Consulta | Descrição |
|----|-----------|-----------|
| 1 | Quantos pedidos foram feitos por cada cliente | Mostra o total de pedidos agrupado por cliente |
| 2 | Algum vendedor também é fornecedor | Verifica interseções entre vendedores e fornecedores |
| 3 | Relação de produtos, fornecedores e estoques | Lista completa com nomes e quantidades |
| 4 | Relação de fornecedores e produtos | Mostra quem fornece cada produto |
| 5 | Pedidos com status e forma de pagamento | Traz informações consolidadas de venda e pagamento |
| 6 | Acompanhamento das entregas | Mostra status e código de rastreamento |
| 7 | Total de vendas por vendedor | Soma dos valores pagos por cada vendedor |
| 8 | Estoques com menos de 20 unidades | Controle de itens em baixa quantidade |
| 9 | Média de valor dos pedidos por cliente | Análise de ticket médio |
| 10 | Produtos mais caros (Top 3) | Ranking de produtos por preço |

---

## ⚙️ Tecnologias Utilizadas

- **MySQL Server 8+**
- **MySQL Workbench**
- **SQL (Structured Query Language)**
- **Git / GitHub**

---

## 🚀 Como Executar o Projeto

1. Clone o repositório:
   ```bash
   git clone https://github.com/SEU-USUARIO/ecommerce-mysql.git
