USE oficina_db_dio;

INSERT INTO clientes (cpf, p_nome, u_nome, idade, sexo, data_nasc) VALUES
('12345678901', 'Ricardo', 'Oliveira', 34, 'm', '1992-05-15'),
('23456789012', 'Mariana', 'Silva', 28, 'f', '1998-11-20'),
('34567890123', 'Carlos', 'Drummond', 52, 'm', '1974-03-10'),
('45678901234', 'Beatriz', 'Souza', 41, 'f', '1985-07-22'),
('56789012345', 'André', 'Matos', 23, 'm', '2003-01-30'),
('67890123456', 'Julia', 'Nunes', NULL, 'f', '1995-12-05'),
('78901234567', 'Roberto', 'Farias', 60, 'm', '1966-08-14'),
('89012345678', 'Fernanda', 'Lima', 31, 'f', '1995-04-18'),
('90123456789', 'Alex', 'Pereira', NULL, 'o', '1990-09-25'),
('01234567890', 'Patrícia', 'Melo', 37, 'f', '1989-02-12');

INSERT INTO funcionarios (p_nome, u_nome, setor) VALUES
('Jorge', 'Santos', 'Mecânica Geral'),
('Cláudio', 'Ferreira', 'Lataria'),
('Marcos', 'Rocha', 'Elétrica'),
('Sérgio', 'Viana', 'Pintura'),
('Felipe', 'Almeida', 'Suspensão'),
('Amanda', 'Costa', 'Atendimento'),
('Lucas', 'Gomes', 'Mecânica Diesel'),
('Thiago', 'Moraes', 'Transmissão'),
('Bruno', 'Teixeira', 'Mecânica Geral'),
('Daniel', 'Ribeiro', 'Diagnóstico');

INSERT INTO enderecos (rua, n_residencia, bairro, cidade, estado, cep) VALUES
('Av. Paulista', '1500', 'Bela Vista', 'São Paulo', 'SP', '01310200'),
('Rua das Flores', '42', 'Centro', 'Curitiba', 'PR', '80010000'),
('Rua Bahia', '89B', 'Lourdes', 'Belo Horizonte', 'MG', '30160010'),
('Av. Atlântica', '204', 'Copacabana', 'Rio de Janeiro', 'RJ', '22021001'),
('Rua XV de Novembro', '77', 'Centro', 'Blumenau', 'SC', '89010001'),
('Rua Amauri', '300', 'Itaim Bibi', 'São Paulo', 'SP', '01448000'),
('Av. Sete de Setembro', '12', 'Rebouças', 'Curitiba', 'PR', '80230000'),
('Rua do Imperador', '991', 'Centro', 'Petrópolis', 'RJ', '25620000'),
('Av. Getúlio Vargas', '500', 'Funcionários', 'Belo Horizonte', 'MG', '30112020'),
('Rua Chile', '5', 'Ribeira', 'Natal', 'RN', '59012000');

INSERT INTO tipopagamento (descricao) VALUES
('Cartão de Crédito'),
('Cartão de Débito'),
('Dinheiro'),
('Pix'),
('Boleto Bancário');

INSERT INTO categoriaservico (descricao) VALUES
('Manutenção Preventiva'),
('Reparo Motor'),
('Sistema Elétrico'),
('Troca de Óleo'),
('Alinhamento e Balanceamento');

INSERT INTO categoriaproduto (descricao) VALUES
('Lubrificantes'),
('Filtros'),
('Pneus'),
('Peças de Motor'),
('Iluminação');

INSERT INTO clienteenderecos (cliente_id, endereco_id) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);

INSERT INTO automoveis (cliente_id, n_placa, modelo, fabricante) VALUES
(1, 'ABC1234', 'Civic', 'Honda'),
(2, 'DEF5678', 'Onix', 'Chevrolet'),
(3, 'GHI9012', 'Corolla', 'Toyota'),
(4, 'JKL3456', 'HB20', 'Hyundai'),
(5, 'MNO7890', 'Uno', 'Fiat'),
(6, 'PQR1234', 'Gol', 'Volkswagen'),
(7, 'STU5678', 'Compass', 'Jeep'),
(8, 'VWX9012', 'EcoSport', 'Ford'),
(9, 'YZA3456', 'Sandero', 'Renault'),
(10, 'BCD7890', 'Kwid', 'Renault'),
(1, 'ZZZ9999', 'Fit', 'Honda');

INSERT INTO pedidos (cliente_id, funcionario_id, tipopagamento_id, data_pedido, status_pedido) VALUES
(1, 1, 1, '2022-03-10 14:30:00', 'concluido'),
(2, 2, 2, '2022-06-15 09:00:00', 'concluido'),
(3, 3, 3, '2023-01-20 11:20:00', 'cancelado'),
(4, 4, 1, '2023-04-12 16:45:00', 'concluido'),
(5, 5, 4, '2023-08-05 10:15:00', 'concluido'),
(1, 1, 1, '2023-11-22 08:30:00', 'concluido'),
(6, 6, 2, '2024-02-14 13:00:00', 'concluido'),
(7, 7, 5, '2024-05-30 17:10:00', 'cancelado'),
(8, 8, 4, '2024-09-18 15:40:00', 'concluido'),
(9, 9, 3, '2024-12-05 09:50:00', 'ativo'),
(10, 10, 1, '2025-01-15 10:00:00', 'concluido'),
(1, 2, 4, '2025-02-10 14:00:00', 'aguardando'),
(2, 3, 1, '2025-03-22 11:00:00', 'ativo'),
(4, 5, 2, '2022-12-01 08:00:00', 'concluido'),
(3, 1, 1, '2023-05-15 14:30:00', 'concluido'),
(5, 8, 4, '2024-01-10 09:15:00', 'concluido'),
(7, 4, 1, '2024-07-22 16:20:00', 'concluido'),
(6, 9, 3, '2025-04-05 10:45:00', 'ativo'),
(8, 2, 2, '2025-06-12 13:30:00', 'aguardando'),
(10, 6, 4, '2025-08-20 15:00:00', 'concluido'),
(2, 7, 1, '2026-01-05 09:00:00', 'ativo'),
(1, 10, 1, '2026-02-01 11:30:00', 'aguardando'),
(9, 3, 4, '2023-10-10 14:00:00', 'concluido'),
(4, 2, 1, '2024-03-15 10:00:00', 'concluido'),
(5, 5, 2, '2025-11-12 16:00:00', 'ativo');

INSERT INTO itenspedidos (pedido_id, quantidade, preco_unitario) VALUES
(1, 1, 250.00), (2, 2, 150.00), (3, 1, 1200.00), (4, 1, 80.00), (5, 4, 45.00),
(6, 1, 350.00), (7, 1, 500.00), (8, 1, 2500.00), (9, 2, 300.00), (10, 1, 150.00),
(11, 1, 90.00), (12, 1, 400.00), (13, 1, 220.00), (14, 2, 60.00), (15, 1, 180.00),
(16, 1, 1000.00), (17, 1, 55.00), (18, 1, 320.00), (19, 1, 75.00), (20, 1, 150.00),
(21, 1, 200.00), (22, 1, 900.00), (23, 1, 120.00), (24, 1, 35.00), (25, 1, 600.00);

INSERT INTO servicos (categoria_id, descricao, preco) VALUES
(1, 'Revisão 20k km', 250.00),
(2, 'Retífica de Cabeçote', 1200.00),
(3, 'Reparo Alternador', 350.00),
(4, 'Troca Óleo Sintético', 150.00),
(5, 'Alinhamento 3D', 90.00),
(1, 'Higienização Ar', 80.00),
(3, 'Troca de Bateria', 400.00),
(5, 'Cambagem', 120.00);

INSERT INTO produtos (categoria_id, descricao, preco) VALUES
(1, 'Óleo 5W30 1L', 45.00),
(2, 'Filtro de Ar', 60.00),
(3, 'Pneu Aro 15', 300.00),
(4, 'Correia Dentada', 180.00),
(5, 'Lâmpada H7', 35.00),
(2, 'Filtro de Combustível', 55.00),
(4, 'Pastilha de Freio', 200.00),
(3, 'Pneu Aro 17', 500.00);