-- ==================================================================================
-- Script DML (Data Manipulation Language) - UPDATE e DELETE
-- 3 comandos UPDATE e 3 comandos DELETE com condições
-- ==================================================================================

-- ==================================================================================
-- 1. Comandos UPDATE (Modificação de Dados)
-- ==================================================================================

-- UPDATE 1: Atualizar a situação de uma pessoa assistida que estava em 'Abrigo' para 'Em Reintegração'.
UPDATE PESSOA_ASSISTIDA
SET Situacao_Atual = 'Em Reintegração'
WHERE Nome = 'Luiza Costa' AND Situacao_Atual = 'Abrigo';

-- UPDATE 2: Corrigir o e-mail de um doador.
UPDATE DOADOR
SET Email = 'carlos.silva.novo@email.com'
WHERE ID_Doador = 1;

-- UPDATE 3: Aumentar o estoque mínimo de um item crítico (Leite em Pó) para 50 unidades.
UPDATE ITEM_ESTOQUE
SET Estoque_Minimo = 50
WHERE Nome_Item = 'Leite em Pó';

-- ==================================================================================
-- 2. Comandos DELETE (Exclusão de Dados)
-- ==================================================================================

-- DELETE 1: Excluir um doador que não possui doações registradas (se houvesse um).
-- NOTA: Todos os doadores inseridos possuem doações. Para fins de demonstração, vamos simular a exclusão de um doador de teste.
-- Para o cenário atual, vamos excluir a Doação 3 (Ana Paula), que é a mais recente.
-- A exclusão da DOACAO (tabela pai) acionará o ON DELETE CASCADE na tabela ITEM_DOADO (tabela filho).
DELETE FROM DOACAO
WHERE ID_Doacao = 3;

-- DELETE 2: Excluir um atendimento antigo (anterior a uma data específica).
DELETE FROM ATENDIMENTO
WHERE Data_Atendimento < '2024-11-05 00:00:00';

-- DELETE 3: Excluir um usuário do sistema que não registrou nenhuma doação, atendimento ou distribuição restante.
-- O usuário 'joao.est' (ID 3) registrou a Doação 3, que foi excluída no DELETE 1.
-- Ele não registrou atendimentos ou distribuições. Portanto, a restrição ON DELETE RESTRICT não será violada.
DELETE FROM USUARIO_SISTEMA
WHERE Login = 'joao.est';

-- Fim do Script DML - UPDATE e DELETE
