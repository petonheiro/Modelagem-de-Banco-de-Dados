-- ==================================================================================
-- Script DML (Data Manipulation Language) - SELECTS
-- 5 Consultas complexas para avaliação
-- ==================================================================================

-- Consulta 1: Listar o total de itens doados por cada doador, ordenado pelo maior volume.
-- Uso de JOIN, GROUP BY, SUM, ORDER BY.
SELECT
    D.Nome_Razao_Social AS Doador,
    SUM(IDD.Quantidade_Doada) AS Total_Itens_Doado
FROM DOADOR D
JOIN DOACAO DO ON D.ID_Doador = DO.ID_Doador
JOIN ITEM_DOADO IDD ON DO.ID_Doacao = IDD.ID_Doacao
GROUP BY D.Nome_Razao_Social
ORDER BY Total_Itens_Doado DESC;

-- Consulta 2: Listar as pessoas assistidas que receberam Cobertores e a data da distribuição.
-- Uso de JOIN em 4 tabelas, WHERE para filtrar item específico.
SELECT
    PA.Nome AS Pessoa_Assistida,
    DATE_FORMAT(DI.Data_Distribuicao, '%d/%m/%Y') AS Data_Distribuicao
FROM PESSOA_ASSISTIDA PA
JOIN DISTRIBUICAO DI ON PA.ID_Pessoa = DI.ID_Pessoa
JOIN ITEM_DISTRIBUIDO IDI ON DI.ID_Distribuicao = IDI.ID_Distribuicao
JOIN ITEM_ESTOQUE IE ON IDI.ID_Item = IE.ID_Item
WHERE IE.Nome_Item = 'Cobertor'
ORDER BY DI.Data_Distribuicao DESC;

-- Consulta 3: Listar todos os itens do estoque que estão abaixo do nível mínimo de alerta.
-- Uso de WHERE e alias de coluna.
SELECT
    Nome_Item,
    Unidade_Medida,
    Estoque_Atual,
    Estoque_Minimo,
    (Estoque_Minimo - Estoque_Atual) AS Diferenca
FROM ITEM_ESTOQUE
WHERE Estoque_Atual < Estoque_Minimo
ORDER BY Diferenca DESC;

-- Consulta 4: Detalhar o atendimento mais recente realizado pela atendente 'maria.at'.
-- Uso de JOIN, WHERE, ORDER BY e LIMIT.
SELECT
    PA.Nome AS Pessoa_Assistida,
    AT.Data_Atendimento,
    AT.Descricao_Atendimento,
    US.Nome AS Atendente
FROM ATENDIMENTO AT
JOIN PESSOA_ASSISTIDA PA ON AT.ID_Pessoa = PA.ID_Pessoa
JOIN USUARIO_SISTEMA US ON AT.ID_Usuario = US.ID_Usuario
WHERE US.Login = 'maria.at'
ORDER BY AT.Data_Atendimento DESC
LIMIT 1;

-- Consulta 5: Listar os itens doados que possuem data de validade e que vencem em 2025.
-- Uso de JOIN, WHERE, IS NOT NULL e função de data (YEAR).
SELECT
    IE.Nome_Item,
    IDD.Quantidade_Doada,
    IDD.Data_Validade,
    D.Data_Recebimento
FROM ITEM_DOADO IDD
JOIN ITEM_ESTOQUE IE ON IDD.ID_Item = IE.ID_Item
JOIN DOACAO D ON IDD.ID_Doacao = D.ID_Doacao
WHERE IDD.Data_Validade IS NOT NULL
  AND YEAR(IDD.Data_Validade) = 2025
ORDER BY IDD.Data_Validade ASC;

-- Fim do Script DML - SELECTS
