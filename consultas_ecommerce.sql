-- =======================================================
-- ARQUIVO: consultas_ecommerce.sql
-- DESCRIÇÃO: Consultas SQL para o projeto E-COMMERCE
-- AUTOR: Pedro Viana
-- DATA: 2025-11-11
-- =======================================================

USE ecommerce_db;

-- =======================================================
-- 1️⃣ Quantos pedidos foram feitos por cada cliente
-- =======================================================
SELECT 
    c.nome_cliente,
    COUNT(p.id_pedido) AS total_pedidos
FROM cliente c
LEFT JOIN pedido p ON c.id_cliente = p.id_cliente
GROUP BY c.nome_cliente
ORDER BY total_pedidos DESC;

-- =======================================================
-- 2️⃣ Algum vendedor também é fornecedor?
-- =======================================================
SELECT 
    v.nome_vendedor,
    f.nome_fornecedor
FROM vendedor v
INNER JOIN fornecedor f ON v.nome_vendedor = f.nome_fornecedor;

-- =======================================================
-- 3️⃣ Relação de produtos, fornecedores e estoques
-- =======================================================
SELECT 
    p.nome_produto,
    f.nome_fornecedor,
    e.quantidade,
    e.localizacao
FROM produto p
INNER JOIN fornecedor f ON p.id_fornecedor = f.id_fornecedor
INNER JOIN estoque e ON p.id_produto = e.id_produto
ORDER BY p.nome_produto;

-- =======================================================
-- 4️⃣ Relação de nomes de fornecedores e produtos
-- =======================================================
SELECT 
    f.nome_fornecedor,
    p.nome_produto
FROM fornecedor f
INNER JOIN produto p ON f.id_fornecedor = p.id_fornecedor
ORDER BY f.nome_fornecedor;

-- =======================================================
-- 5️⃣ Pedidos com status, forma de pagamento e total
-- =======================================================
SELECT 
    c.nome_cliente,
    p.id_pedido,
    p.status_pedido,
    pg.tipo_pagamento,
    pg.valor_pago
FROM pedido p
INNER JOIN cliente c ON p.id_cliente = c.id_cliente
INNER JOIN pagamento pg ON pg.id_pedido = p.id_pedido
ORDER BY c.nome_cliente;

-- =======================================================
-- 6️⃣ Acompanhamento das entregas (status e rastreio)
-- =======================================================
SELECT 
    c.nome_cliente,
    p.id_pedido,
    e.status_entrega,
    e.codigo_rastreio,
    e.data_envio,
    e.data_entrega
FROM entrega e
INNER JOIN pedido p ON e.id_pedido = p.id_pedido
INNER JOIN cliente c ON p.id_cliente = c.id_cliente
ORDER BY e.status_entrega;

-- =======================================================
-- 7️⃣ Total de vendas por vendedor
-- =======================================================
SELECT 
    v.nome_vendedor,
    SUM(pg.valor_pago) AS total_vendido
FROM vendedor v
INNER JOIN pedido p ON v.id_vendedor = p.id_vendedor
INNER JOIN pagamento pg ON pg.id_pedido = p.id_pedido
GROUP BY v.nome_vendedor
ORDER BY total_vendido DESC;

-- =======================================================
-- 8️⃣ Estoques com menos de 20 unidades
-- =======================================================
SELECT 
    p.nome_produto,
    e.quantidade,
    e.localizacao
FROM produto p
INNER JOIN estoque e ON p.id_produto = e.id_produto
WHERE e.quantidade < 20
ORDER BY e.quantidade ASC;

-- =======================================================
-- 9️⃣ Média de valor dos pedidos por cliente
-- =======================================================
SELECT 
    c.nome_cliente,
    ROUND(AVG(pg.valor_pago), 2) AS media_valor_pedidos
FROM cliente c
INNER JOIN pedido p ON c.id_cliente = p.id_cliente
INNER JOIN pagamento pg ON pg.id_pedido = p.id_pedido
GROUP BY c.nome_cliente
HAVING media_valor_pedidos > 0
ORDER BY media_valor_pedidos DESC;

-- =======================================================
-- 🔟 Produtos mais caros (Top 3)
-- =======================================================
SELECT 
    nome_produto,
    preco
FROM produto
ORDER BY preco DESC
LIMIT 3;

-- =======================================================
-- FIM DO ARQUIVO
-- =======================================================
