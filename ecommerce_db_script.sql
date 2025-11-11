USE ecommerce_db;

INSERT INTO entrega (id_pedido, status_entrega, codigo_rastreio, data_entrega)
VALUES
(1, 'Entregue', 'BR123456789BR', '2025-11-05 14:30:00'),
(2, 'Em transporte', 'BR987654321BR', NULL),
(3, 'Entregue', 'BR192837465BR', '2025-11-07 10:15:00'),
(4, 'Cancelada', NULL, NULL),
(5, 'Aguardando envio', 'BR564738291BR', NULL);

SELECT * FROM entrega;