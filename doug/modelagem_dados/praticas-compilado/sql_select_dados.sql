-- ==============================================================================
-- CONSULTA 1: Relatório de Auditoria de Logs de Envio
-- Objetivo: Rastrear quais usuários realizaram ações nos arquivos, trazendo o 
-- nome do arquivo, a pasta de destino e o tipo de ação efetuada.
-- Filtros e Ordenação: Ordenado pela data do evento de forma decrescente (mais recente primeiro).
-- Cláusulas Utilizadas: INNER JOIN, WHERE, ORDER BY, LIMIT.
-- ==============================================================================

SELECT 
    L.ID_LOG AS "Código do Log",
    U.NOME AS "Nome do Usuário",
    A.NOME_ARQ AS "Nome do Arquivo",
    D.NOME_PASTA AS "Diretório de Destino",
    TA.NOME_ACAO AS "Ação Realizada",
    L.DATA_CRIACAO AS "Data/Hora do Evento"
FROM LOG_ENVIO L
INNER JOIN USUARIO U ON L.CPF = U.CPF
INNER JOIN ARQUIVO A ON L.ID_ARQUIVO = A.ID_ARQUIVO
INNER JOIN DIRETORIO D ON L.ID_DIRETORIO = D.ID_DIRETORIO
INNER JOIN TIPO_ACAO TA ON L.ID_ACAO = TA.ID_ACAO
WHERE U.ATIVO = TRUE -- Traz apenas logs de usuários que estão ativos no sistema
ORDER BY L.DATA_CRIACAO DESC -- Ordena cronologicamente do mais recente para o mais antigo
LIMIT 5; -- Limita o resultado às 5 últimas ações para otimizar o relatório de tela


-- ==============================================================================
-- CONSULTA 2: Mapeamento de Permissões Efetivas por Usuário
-- Objetivo: Descobrir quais permissões reais de segurança um usuário possui no 
-- sistema através da herança dos grupos aos quais ele está associado (Padrão RBAC).
-- Filtros e Ordenação: Filtrado por um CPF específico e ordenado pelo nome da permissão.
-- Cláusulas Utilizadas: INNER JOIN, WHERE, ORDER BY.
-- ==============================================================================

SELECT 
    U.NOME AS "Usuário",
    G.NOME_GRUPO AS "Grupo Vinculado",
    P.NOME_PERMISSAO AS "Código da Permissão",
    P.DESCRICAO AS "Descrição do Direito de Acesso"
FROM USUARIO U
INNER JOIN GRUPO_USUARIO GU ON U.CPF = GU.CPF
INNER JOIN GRUPO G ON GU.ID_GRUPO = G.ID_GRUPO
INNER JOIN GRUPO_PERMISSAO GP ON G.ID_GRUPO = GP.ID_GRUPO
INNER JOIN PERMISSAO P ON GP.ID_PERMISSAO = P.ID_PERMISSAO
WHERE U.CPF = '111.222.333-44' -- Filtra especificamente para auditar o perfil do Carlos Augusto
ORDER BY P.NOME_PERMISSAO ASC; -- Organiza as permissões em ordem alfabética


-- ==============================================================================
-- CONSULTA 3: Listagem de Arquivos Ativos por Diretório e Status
-- Objetivo: Listar os metadados técnicos dos arquivos armazenados, o caminho 
-- físico do servidor e a situação atual do documento.
-- Filtros e Ordenação: Traz apenas arquivos com status "Aprovado / Ativo" (ID 2), 
-- ordenando pelo tamanho do arquivo em bytes (do maior para o menor).
-- Cláusulas Utilizadas: INNER JOIN, WHERE, ORDER BY, LIMIT.
-- ==============================================================================

SELECT 
    A.ID_ARQUIVO AS "ID",
    A.NOME_ARQ AS "Nome do Arquivo",
    D.CAMINHO_COMPLETO AS "Caminho no Servidor",
    SA.DESCRICAO AS "Status Atual",
    A.TAMANHO_BYTE AS "Tamanho (Bytes)",
    A.DATA_UPLOAD AS "Data de Envio"
FROM ARQUIVO A
INNER JOIN DIRETORIO D ON A.ID_DIRETORIO = D.ID_DIRETORIO
INNER JOIN STATUS_ARQUIVO SA ON A.ID_STATUS = SA.ID_STATUS
WHERE A.ID_STATUS = 2 -- Filtra apenas arquivos aprovados e ativos no repositório
ORDER BY A.TAMANHO_BYTE DESC -- Ordena do maior arquivo para o menor arquivo (Top Size)
LIMIT 10; -- Limita aos 10 maiores arquivos do diretório para análise de armazenamento
