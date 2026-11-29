# ArkDoc - Sistema Local de Arquivamento e Auditoria Digital

O **ArkDoc** é uma solução de software para desktop/servidor local voltada ao armazenamento seguro, categorização e auditoria de documentos corporativos. O sistema opera 100% offline ou em rede interna, garantindo que os arquivos da empresa não dependam da nuvem para permanecerem seguros e acessíveis.

---

## 🚀 Sobre o Projeto

O ArkDoc nasceu da necessidade de centralizar o fluxo de arquivos digitais em empresas que exigem controle rigoroso sobre quem acessa, altera ou envia documentos. O sistema conta com uma tela de **login obrigatório** e utiliza o modelo **RBAC (Controle de Acesso Baseado em Papéis)** para garantir que cada usuário visualize apenas o que seu departamento permite.

### Principais Funcionalidades do Software:
* **Autenticação Segura:** Controle de login local com criptografia de senhas.
* **Módulo de Repositório Estruturado:** Mapeamento automático de pastas físicas no servidor local (Diretórios).
* **Gestão de Ciclo de Vida:** Controle de estados de arquivos (Pendente, Aprovado, Arquivado).
* **Tratamento de Integridade:** Geração automática de chaves Hash (SHA-256) para garantir que os arquivos não foram adulterados no disco.
* **Módulo de Caixa-Preta (Log_Envio):** Motor de auditoria imutável que registra quem fez o quê, onde e quando com cada arquivo do sistema.

---

## 📐 Arquitetura do Sistema e Modelo de Dados

O motor do ArkDoc é sustentado por um banco de dados relacional totalmente otimizado na **Terceira Forma Normal (3FN)**, garantindo que o programa seja leve, rápido e imune à duplicação de dados. 

A arquitetura lógica do sistema divide-se em 3 pilares principais:
1. **Módulo de Segurança (Acesso):** Gerenciado pelas tabelas `USUARIO`, `GRUPO`, `PERMISSAO` e suas associações compostas.
2. **Módulo de Armazenamento (Físico):** Controlado pelas tabelas `ARQUIVO`, `DIRETORIO` e `STATUS_ARQUIVO`.
3. **Módulo de Compliance (Auditoria):** Centralizado nas tabelas `LOG_ENVIO` e `TIPO_ACAO`.

---

## 🛠️ Como Configurar e Avaliar o Projeto (Instruções do Desenvolvedor)

Para simular o funcionamento do ecossistema do **ArkDoc**, os scripts SQL anexos devem ser executados na ordem lógica de dependência de componentes do programa:

### 1️⃣ Inicialização do Core do Sistema (`01_schema.sql`)
Executa a criação física das tabelas e amarrações de chaves primárias e estrangeiras. Este script monta a infraestrutura onde o software ArkDoc opera.

### 2️⃣ Carga de Dados de Fábrica e Simulação (`02_data_population.sql`)
Insere os dados iniciais obrigatórios (as permissões padrão do ArkDoc, status do sistema e ações de log), além de simular usuários, grupos e arquivos para testes de funcionamento.

### 3️⃣ Testes de Painel e Operações Corporativas (`03_queries_and_maintenance.sql`)
Contém os comandos reais que a aplicação ArkDoc executa por debaixo dos panos:
* **Relatórios de Auditoria:** Consultas com `JOIN` e `ORDER BY` que o administrador usa na tela de histórico de logs.
* **Manutenção e Atualizações:** Comandos `UPDATE` simulando a movimentação de arquivos entre pastas locais e alterações cadastrais.
* **Revogação e Limpeza:** Comandos `DELETE` simulando a remoção de direitos de acesso de colaboradores no painel de controle.

---

## ⚙️ Pré-requisitos Técnicos para Execução
* SGBD Relacional (Recomendado: **MySQL 8.0+** ou **PostgreSQL 13+**).
* Interpretador SQL ou ferramenta de gerenciamento (DBeaver, MySQL Workbench, etc.).
* Permissões de administrador de banco de dados (`Root`/`Dba`).
