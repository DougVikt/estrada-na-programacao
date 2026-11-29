-- ==============================================================================
-- BLOCCO 1: CADASTROS BASE / ENTIDADES INDEPENDENTES (TABELAS FORTES)
-- Justificativa: Esses registros não possuem chaves estrangeiras (FK) e servem 
-- como base de dados mestres para o restante do ecossistema do sistema.
-- ==============================================================================

-- 1.1 POVOAMENTO DA TABELA: USUARIO
-- Inserção de perfis administrativos e operacionais fictícios para testes de acesso.
INSERT INTO USUARIO (CPF, NOME, EMAIL, SENHA, ATIVO, DATA_CRIADO, ULTIMO_LOGIN) VALUES
('111.222.333-44', 'Carlos Augusto Silva', 'carlos.silva@empresa.com', '$2b$12$K7e9...', TRUE, '2026-01-10 08:00:00', '2026-11-29 10:15:00'),
('555.666.777-88', 'Ana Beatriz Souza', 'ana.souza@empresa.com', '$2b$12$X9r2...', TRUE, '2026-02-15 09:30:00', '2026-11-28 14:22:00'),
('999.888.777-66', 'Marcos Oliveira Lima', 'marcos.lima@empresa.com', '$2b$12$L3p4...', FALSE, '2026-03-20 11:00:00', '2026-09-05 17:40:00');

-- 1.2 POVOAMENTO DA TABELA: GRUPO
-- Definição dos departamentos ou níveis hierárquicos de acesso organizacional.
INSERT INTO GRUPO (ID_GRUPO, NOME_GRUPO, DESCRICAO, FUNCAO, SETOR) VALUES
(1, 'Administradores', 'Acesso total e gerenciamento global do sistema', 'Gerência', 'TI'),
(2, 'Operadores RH', 'Visualização e upload de arquivos de colaboradores', 'Analistas', 'Recursos Humanos'),
(3, 'Auditoria Externa', 'Acesso restrito de leitura para validação de conformidade', 'Auditores', 'Compliance');

-- 1.3 POVOAMENTO DA TABELA: PERMISSAO
-- Catálogo de ações brutas do sistema que serão associadas aos grupos posteriormente.
INSERT INTO PERMISSAO (ID_PERMISSAO, NOME_PERMISSAO, DESCRICAO) VALUES
(10, 'READ_ALL', 'Permissão para ler e visualizar qualquer documento'),
(20, 'WRITE_FILE', 'Permissão para realizar upload e criar novos arquivos'),
(30, 'DELETE_FILE', 'Permissão de exclusão lógica ou física de registros'),
(40, 'MANAGE_USERS', 'Permissão para gerenciar contas de usuários e grupos');

-- 1.4 POVOAMENTO DA TABELA: STATUS_ARQUIVO
-- Estados possíveis do ciclo de vida que um arquivo assume no repositório.
INSERT INTO STATUS_ARQUIVO (ID_STATUS, DESCRICAO) VALUES
(1, 'Pendente de Análise'),
(2, 'Aprovado / Ativo'),
(3, 'Rejeitado / Inválido'),
(4, 'Arquivado / Histórico');

-- 1.5 POVOAMENTO DA TABELA: DIRETORIO
-- Mapeamento das pastas lógicas/físicas de armazenamento estruturado de arquivos.
INSERT INTO DIRETORIO (ID_DIRETORIO, NOME_PASTA, CAMINHO_COMPLETO) VALUES
(100, 'root_ti', '/var/storage/ti/documents/'),
(200, 'rh_contratos', '/var/storage/rh/contratos/2026/'),
(300, 'auditoria_2026', '/var/storage/compliance/auditoria/');

-- 1.6 POVOAMENTO DA TABELA: TIPO_ACAO
-- Dicionário estático para categorização tipada dos eventos de log de auditoria.
INSERT INTO TIPO_ACAO (ID_ACAO, NOME_ACAO) VALUES
(1, 'UPLOAD'),
(2, 'DOWNLOAD'),
(3, 'ALTERACAO_STATUS'),
(4, 'EXCLUSAO');


-- ==============================================================================
-- BLOCCO 2: TABELAS DEPENDENTES (COM CHAVES ESTRANGEIRAS SIMPLES - FK)
-- Justificativa: Estas tabelas exigem que as entidades do Bloco 1 existam, 
-- respeitando as chaves estrangeiras de amarração de status e pastas.
-- ==============================================================================

-- 2.1 POVOAMENTO DA TABELA: ARQUIVO
-- Metadados de arquivos vinculados a seus respectivos diretórios e status atuais.
INSERT INTO ARQUIVO (ID_ARQUIVO, ID_STATUS, ID_DIRETORIO, NOME_ARQ, HASH_SHA, DATA_UPLOAD, QUANT_PAGINAS, TAMANHO_BYTE) VALUES
(1001, 2, 100, 'config_firewall.json', '8f32c7ab...', '2026-11-20 10:00:00', 1, 2048),
(1002, 1, 200, 'admissao_joao_silva.pdf', '4a91b2e3...', '2026-11-25 11:30:00', 15, 458912),
(1003, 4, 300, 'relatorio_fiscal_v1.xlsx', '7c82d9f4...', '2026-05-10 16:45:00', 3, 1048576);

-- 2.2 POVOAMENTO DA TABELA: LOG_ENVIO
-- Histórico cronológico das ações efetuadas por usuários sobre os arquivos do ecossistema.
INSERT INTO LOG_ENVIO (ID_LOG, ID_DIRETORIO, ID_ARQUIVO, ID_ACAO, CPF, DATA_CRIACAO, DATA_EDITADO) VALUES
(50001, 100, 1001, 1, '111.222.333-44', '2026-11-20 10:00:00', NULL),
(50002, 200, 1002, 1, '555.666.777-88', '2026-11-25 11:30:00', NULL),
(50003, 300, 1003, 3, '111.222.333-44', '2026-11-26 09:12:00', '2026-11-26 09:15:00');


-- ==============================================================================
-- BLOCCO 3: TABELAS ASSOCIATIVAS (CHAVES PRIMÁRIAS COMPOSTAS - PK/FK)
-- Justificativa: Resolução física de relacionamentos Muitos-para-Muitos (N:N).
-- Os pares de IDs garantem a integridade das regras da 1FN e 2FN evitando duplicados.
-- ==============================================================================

-- 3.1 POVOAMENTO DA TABELA: GRUPO_USUARIO
-- Associa usuários a grupos específicos, permitindo herança de acessos por departamento.
INSERT INTO GRUPO_USUARIO (CPF, ID_GRUPO, DATA_CRIACAO) VALUES
('111.222.333-44', 1, '2026-01-10 08:05:00'), -- Carlos associado aos Administradores
('555.666.777-88', 2, '2026-02-15 09:35:00'), -- Ana associada ao RH
('111.222.333-44', 3, '2026-11-01 10:00:00'); -- Carlos também associado à Auditoria (Múltiplos Grupos)

-- 3.2 POVOAMENTO DA TABELA: GRUPO_ARQUIVO
-- Define quais grupos corporativos possuem direitos de acesso sobre determinados arquivos.
INSERT INTO GRUPO_ARQUIVO (ID_ARQUIVO, ID_GRUPO, DATA_CRIACAO) VALUES
(1001, 1, '2026-11-20 10:01:00'), -- Arquivo de TI visível para Administradores
(1002, 2, '2026-11-25 11:31:00'), -- Arquivo de RH visível para o setor de RH
(1003, 3, '2026-11-26 09:00:00'); -- Relatório de auditoria visível para Auditores

-- 3.3 POVOAMENTO DA TABELA: GRUPO_PERMISSAO
-- Vincula permissões lógicas operacionais aos papéis e grupos organizacionais.
INSERT INTO GRUPO_PERMISSAO (ID_PERMISSAO, ID_GRUPO) VALUES
(10, 1), -- Administradores podem Ler (READ_ALL)
(20, 1), -- Administradores podem Gravar (WRITE_FILE)
(30, 1), -- Administradores podem Excluir (DELETE_FILE)
(40, 1), -- Administradores podem Gerenciar Contas (MANAGE_USERS)
(10, 2), -- RH pode Ler (READ_ALL)
(20, 2), -- RH pode Gravar (WRITE_FILE)
(10, 3); -- Auditoria possui EXCLUSIVAMENTE acesso de Leitura (READ_ALL)
