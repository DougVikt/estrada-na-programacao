-- ==============================================================================
-- DELETE 1: Revogação de Vínculo Organizacional (Tabela Associativa)
-- Cenário: O colaborador Carlos Augusto Silva (CPF '111.222.333-44') encerrou seu
-- período de suporte ao setor de Compliance e deve ser removido do grupo de 
-- 'Auditoria Externa' (ID 3).
-- Justificativa Técnica: Como é uma tabela associativa (N:N), a exclusão apaga 
-- apenas o vínculo de acesso, sem excluir o usuário ou o grupo do sistema.
-- ==============================================================================

DELETE FROM GRUPO_USUARIO
WHERE CPF = '111.222.333-44' 
  AND ID_GRUPO = 3; -- Filtro composto preciso para atingir a linha exata da relação


-- ==============================================================================
-- DELETE 2: Remoção de Permissão Específica de um Grupo de Trabalho
-- Cenário: A política de segurança mudou e o setor de Recursos Humanos (ID 2)
-- não deve mais possuir a permissão de ler todos os documentos (ID 10 - READ_ALL).
-- Justificativa Técnica: Remove o direito de acesso do grupo na tabela associativa 
-- `GRUPO_PERMISSAO` sem afetar o cadastro mestre da permissão em si.
-- ==============================================================================

DELETE FROM GRUPO_PERMISSAO
WHERE ID_GRUPO = 2 
  AND ID_PERMISSAO = 10; -- Garante que a permissão 10 seja retirada apenas do grupo 2


-- ==============================================================================
-- DELETE 3: Exclusão de Registro sem Dependentes Ativos (Tabela de Log Antigo)
-- Cenário: O setor de TI executou uma rotina de limpeza e precisa apagar um 
-- registro de log específico (ID 50003) que foi gerado incorretamente ou duplicado.
-- Justificativa Técnica: Por ser um registro na ponta final do relacionamento 
-- (tabela fraca `LOG_ENVIO`), nenhuma outra tabela depende desse ID_LOG, permitindo
-- a exclusão segura e direta por meio de sua Chave Primária.
-- ==============================================================================

DELETE FROM LOG_ENVIO
WHERE ID_LOG = 50003; -- Filtro cirúrgico pela Chave Primária (PK) da tabela de logs
