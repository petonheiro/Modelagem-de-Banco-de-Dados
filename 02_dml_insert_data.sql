-- ==================================================================================
-- Script DML (Data Manipulation Language) - INSERTS
-- Popula as tabelas principais com dados de exemplo
-- ==================================================================================

-- 1. USUARIO_SISTEMA (3 Usuários)
INSERT INTO USUARIO_SISTEMA (Nome, Login, Senha, Perfil) VALUES
('Admin Geral', 'admin', 'hash_admin_123', 'Admin'),
('Atendente Maria', 'maria.at', 'hash_maria_456', 'Atendente'),
('Estoquista João', 'joao.est', 'hash_joao_789', 'Estoquista');

-- 2. DOADOR (3 Doadores - 2 PF, 1 PJ)
INSERT INTO DOADOR (Nome_Razao_Social, CPF_CNPJ, Telefone, Email) VALUES
('Carlos Silva', '111.222.333-44', '(11) 98765-4321', 'carlos.silva@email.com'),
('Empresa Solidária LTDA', '00.111.222/0001-33', '(11) 3333-4444', 'contato@empresa.com'),
('Ana Paula Santos', NULL, '(21) 99999-8888', 'ana.santos@email.com');

-- 3. PESSOA_ASSISTIDA (3 Pessoas Assistidas)
INSERT INTO PESSOA_ASSISTIDA (Nome, CPF, Data_Nascimento, Situacao_Atual, Data_Cadastro) VALUES
('Pedro Alves', '555.666.777-88', '1985-05-10', 'Morador de Rua', '2024-10-01'),
('Luiza Costa', NULL, '1992-11-25', 'Abrigo', '2024-10-15'),
('Rafaela Souza', '999.888.777-66', '2000-01-01', 'Em Reintegração', '2024-11-05');

-- 4. ITEM_ESTOQUE (5 Itens)
INSERT INTO ITEM_ESTOQUE (Nome_Item, Unidade_Medida, Estoque_Atual, Estoque_Minimo) VALUES
('Arroz 5kg', 'UN', 150, 50),
('Camiseta M', 'UN', 200, 100),
('Sabonete', 'UN', 500, 200),
('Leite em Pó', 'KG', 80, 30),
('Cobertor', 'UN', 50, 20);

-- 5. DOACAO (3 Doações)
-- Doação 1: Carlos Silva (ID 1) registrada por Admin (ID 1)
INSERT INTO DOACAO (Data_Recebimento, ID_Doador, ID_Usuario_Registro) VALUES
('2024-11-01 10:00:00', 1, 1);
-- Doação 2: Empresa Solidária (ID 2) registrada por Maria (ID 2)
INSERT INTO DOACAO (Data_Recebimento, ID_Doador, ID_Usuario_Registro) VALUES
('2024-11-05 14:30:00', 2, 2);
-- Doação 3: Ana Paula (ID 3) registrada por João (ID 3)
INSERT INTO DOACAO (Data_Recebimento, ID_Doador, ID_Usuario_Registro) VALUES
('2024-11-10 09:00:00', 3, 3);

-- 6. ITEM_DOADO (Itens associados às Doações)
-- Doação 1 (ID 1): Arroz, Sabonete
INSERT INTO ITEM_DOADO (ID_Doacao, ID_Item, Quantidade_Doada, Data_Validade) VALUES
(1, 1, 10, '2025-12-31'), -- Arroz 5kg
(1, 3, 50, NULL); -- Sabonete

-- Doação 2 (ID 2): Camiseta M, Cobertor
INSERT INTO ITEM_DOADO (ID_Doacao, ID_Item, Quantidade_Doada, Data_Validade) VALUES
(2, 2, 100, NULL), -- Camiseta M
(2, 5, 30, NULL); -- Cobertor

-- Doação 3 (ID 3): Leite em Pó
INSERT INTO ITEM_DOADO (ID_Doacao, ID_Item, Quantidade_Doada, Data_Validade) VALUES
(3, 4, 20, '2025-06-30'); -- Leite em Pó

-- 7. ATENDIMENTO (2 Atendimentos)
-- Atendimento 1: Pedro Alves (ID 1) por Maria (ID 2)
INSERT INTO ATENDIMENTO (Data_Atendimento, Descricao_Atendimento, ID_Pessoa, ID_Usuario) VALUES
('2024-11-02 11:00:00', 'Primeiro contato. Avaliação de necessidades básicas: alimentação e higiene.', 1, 2);
-- Atendimento 2: Luiza Costa (ID 2) por Maria (ID 2)
INSERT INTO ATENDIMENTO (Data_Atendimento, Descricao_Atendimento, ID_Pessoa, ID_Usuario) VALUES
('2024-11-06 15:00:00', 'Acompanhamento no abrigo. Necessidade de roupas de frio.', 2, 2);

-- 8. DISTRIBUICAO (2 Distribuições)
-- Distribuição 1: Pedro Alves (ID 1) por Maria (ID 2)
INSERT INTO DISTRIBUICAO (Data_Distribuicao, ID_Pessoa, ID_Usuario) VALUES
('2024-11-03 12:00:00', 1, 2);
-- Distribuição 2: Luiza Costa (ID 2) por Maria (ID 2)
INSERT INTO DISTRIBUICAO (Data_Distribuicao, ID_Pessoa, ID_Usuario) VALUES
('2024-11-07 16:00:00', 2, 2);

-- 9. ITEM_DISTRIBUIDO (Itens associados às Distribuições)
-- Distribuição 1 (ID 1): Arroz, Sabonete
INSERT INTO ITEM_DISTRIBUIDO (ID_Distribuicao, ID_Item, Quantidade_Distribuida) VALUES
(1, 1, 2), -- Arroz 5kg
(1, 3, 5); -- Sabonete

-- Distribuição 2 (ID 2): Camiseta M, Cobertor
INSERT INTO ITEM_DISTRIBUIDO (ID_Distribuicao, ID_Item, Quantidade_Distribuida) VALUES
(2, 2, 1), -- Camiseta M
(2, 5, 1); -- Cobertor

-- Fim do Script DML - INSERTS
