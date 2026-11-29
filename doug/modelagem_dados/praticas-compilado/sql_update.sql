-- ==============================================================================
-- UPDATE 1: Atualização Cadastral e Alteração de Estado de Segurança
-- Cenário: O usuário 'Marcos Oliveira Lima' trocou de e-mail corporativo e sua 
-- conta precisa ser reativada no sistema para que ele volte a acessar o portal.
-- Cláusulas Utilizadas: UPDATE, SET, WHERE (usando a Chave Primária CPF).
-- ==============================================================================

UPDATE USUARIO
SET 
    EMAIL = 'marcos.oliveira@empresa.com', -- Atualiza o endereço de e-mail antigo
    ATIVO = TRUE -- Modifica o estado do usuário de inativo para ativo
WHERE CPF = '999.888.777-66'; -- Garante a alteração exclusiva do registro deste usuário


-- ==============================================================================
-- UPDATE 2: Movimentação de Arquivo e Alteração de Status em Cascata Lógica
-- Cenário: O arquivo de RH 'admissao_joao_silva.pdf' (ID 1002) passou pela análise 
-- de compliance. Ele foi aprovado (Status ID 2) e movido fisicamente para a pasta 
-- definitiva de auditoria (Diretório ID 300).
-- Cláusulas Utilizadas: UPDATE, SET, WHERE (usando a Chave Primária ID_ARQUIVO).
-- ==============================================================================

UPDATE ARQUIVO
SET 
    ID_STATUS = 2, -- Altera o estado do arquivo de "Pendente" para "Aprovado / Ativo"
    ID_DIRETORIO = 300 -- Transfere o vínculo de diretório para a pasta de auditoria
WHERE ID_ARQUIVO = 1001; -- Aplica a regra de negócio unicamente sobre o documento alvo


-- ==============================================================================
-- UPDATE 3: Modificação de Permissões de um Papel Organizacional (Grupo)
-- Cenário: O setor de Compliance revisou as políticas de segurança e decidiu que 
-- o grupo 'Operadores RH' (ID 2) precisa ter o nome de exibição e a descrição 
-- ajustados para refletir melhor o escopo de atuação ampliado do departamento.
-- Cláusulas Utilizadas: UPDATE, SET, WHERE (usando a Chave Primária ID_GRUPO).
-- ==============================================================================

UPDATE GRUPO
SET 
    NOME_GRUPO = 'Gestão de Talentos e RH', -- Atualiza a nomenclatura oficial do grupo
    DESCRICAO = 'Controle, gerenciamento de contratos e auditoria interna de colaboradores' -- Amplia a descrição do papel
WHERE ID_GRUPO = 2; -- Garante que apenas o grupo do Recursos Humanos seja afetado
