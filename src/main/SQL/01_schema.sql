-- ============================================================================
-- FIP — Fórum Integrado de Projetos (UEPB)
-- Arquivo: 01_schema.sql (DDL — criação das tabelas do zero)
-- Banco: MySQL 8+ / H2 (modo MySQL) / padrão ANSI SQL
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. LIMPEZA (ordem inversa de dependência: das dependentes para as independentes)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS editais_favoritos;
DROP TABLE IF EXISTS comentarios;
DROP TABLE IF EXISTS postagens;
DROP TABLE IF EXISTS editais;
DROP TABLE IF EXISTS usuarios;

-- ----------------------------------------------------------------------------
-- 2. TABELA: usuarios (independente — não depende de nenhuma outra tabela)
-- Guarda alunos (@aluno.uepb.edu.br), professores (@servidor.uepb.edu.br) e admins.
-- ----------------------------------------------------------------------------
CREATE TABLE usuarios (
    id        BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome      VARCHAR(120) NOT NULL,
    email     VARCHAR(160) NOT NULL UNIQUE,
    senha     VARCHAR(255) NOT NULL,
    perfil    VARCHAR(20)  NOT NULL,
    ativo     BOOLEAN      NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT ck_usuarios_perfil
        CHECK (perfil IN ('ALUNO', 'PROFESSOR', 'ADMIN'))
);

-- ----------------------------------------------------------------------------
-- 3. TABELA: editais (depende de usuarios)
-- Reúne os editais de iniciação científica (PIBIC), extensão (PIBEX),
-- monitoria, estágio e pós-graduação divulgados no portal.
-- ----------------------------------------------------------------------------
CREATE TABLE editais (
    id                BIGINT AUTO_INCREMENT PRIMARY KEY,
    numero_edital     CHAR(8)        NOT NULL UNIQUE,           -- formato fixo ex.: '001/2026'
    titulo            VARCHAR(180)   NOT NULL,
    descricao         VARCHAR(4000)  NOT NULL,
    modalidade        VARCHAR(30)    NOT NULL,
    campus            CHAR(4)        NOT NULL DEFAULT 'CAMP',   -- sigla fixa de 4 letras (CAMP, PATU, GUAR...)
    valor_bolsa       DECIMAL(10,2)  NOT NULL DEFAULT 0.00,     -- dinheiro sempre em DECIMAL, nunca FLOAT
    quantidade_vagas  INTEGER        NOT NULL DEFAULT 1,
    data_abertura     DATE           NOT NULL,
    data_encerramento DATE           NOT NULL,
    link_oficial      VARCHAR(300)   NOT NULL,
    status            VARCHAR(20)    NOT NULL DEFAULT 'ABERTO',
    publicado_por_id  BIGINT         NOT NULL,
    criado_em         TIMESTAMP      NOT NULL DEFAULT CURRENT_TIMESTAMP,

    -- Não permite apagar um usuário que cadastrou editais oficiais no histórico
    CONSTRAINT fk_editais_publicado_por
        FOREIGN KEY (publicado_por_id) REFERENCES usuarios(id)
        ON DELETE RESTRICT,

    CONSTRAINT ck_editais_modalidade
        CHECK (modalidade IN ('PIBIC', 'PIBEX', 'MONITORIA', 'ESTAGIO', 'POS_GRADUACAO')),

    CONSTRAINT ck_editais_status
        CHECK (status IN ('ABERTO', 'EM_ANALISE', 'RESULTADO', 'ENCERRADO', 'CANCELADO')),

    CONSTRAINT ck_editais_valor_bolsa
        CHECK (valor_bolsa >= 0.00),

    CONSTRAINT ck_editais_vagas
        CHECK (quantidade_vagas >= 0),

    CONSTRAINT ck_editais_datas
        CHECK (data_encerramento >= data_abertura)
);

-- ----------------------------------------------------------------------------
-- 4. TABELA: postagens (depende de usuarios e, opcionalmente, de editais)
-- Tópicos do fórum: dúvidas, discussões, vagas de estágio e bolsas de pesquisa.
-- ----------------------------------------------------------------------------
CREATE TABLE postagens (
    id         BIGINT AUTO_INCREMENT PRIMARY KEY,
    titulo     VARCHAR(150)  NOT NULL,
    conteudo   VARCHAR(5000) NOT NULL,
    categoria  VARCHAR(30)   NOT NULL,
    autor_id   BIGINT        NOT NULL,
    edital_id  BIGINT        NULL,                              -- opcional: postagem ligada a um edital específico
    criado_em  TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    editado_em TIMESTAMP     NULL,

    -- Não permite apagar um usuário que possui postagens publicadas (RESTRICT)
    CONSTRAINT fk_postagens_autor
        FOREIGN KEY (autor_id) REFERENCES usuarios(id)
        ON DELETE RESTRICT,

    -- Se um edital for removido, a discussão no fórum continua existindo sem o vínculo (SET NULL)
    CONSTRAINT fk_postagens_edital
        FOREIGN KEY (edital_id) REFERENCES editais(id)
        ON DELETE SET NULL,

    CONSTRAINT ck_postagens_categoria
        CHECK (categoria IN ('DISCUSSAO', 'DUVIDA', 'VAGA_ESTAGIO', 'BOLSA_PESQUISA'))
);

-- ----------------------------------------------------------------------------
-- 5. TABELA: comentarios (depende de postagens e de usuarios)
-- Respostas feitas por alunos e professores dentro de uma postagem do fórum.
-- ----------------------------------------------------------------------------
CREATE TABLE comentarios (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    texto       VARCHAR(2000) NOT NULL,
    postagem_id BIGINT        NOT NULL,
    autor_id    BIGINT        NOT NULL,
    criado_em   TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,

    -- Se a postagem for excluída no fórum, seus comentários são apagados juntos (CASCADE)
    CONSTRAINT fk_comentarios_postagem
        FOREIGN KEY (postagem_id) REFERENCES postagens(id)
        ON DELETE CASCADE,

    -- Não permite apagar usuário com comentários sem antes tratar o histórico (RESTRICT)
    CONSTRAINT fk_comentarios_autor
        FOREIGN KEY (autor_id) REFERENCES usuarios(id)
        ON DELETE RESTRICT
);

-- ----------------------------------------------------------------------------
-- 6. TABELA DE LIGAÇÃO (Muitos-para-Muitos): editais_favoritos
-- Relaciona usuarios <-> editais (quais editais cada aluno/professor salvou).
-- Criada por último pois depende de duas tabelas (usuarios e editais).
-- ----------------------------------------------------------------------------
CREATE TABLE editais_favoritos (
    usuario_id             BIGINT    NOT NULL,
    edital_id              BIGINT    NOT NULL,
    notificar_atualizacoes BOOLEAN   NOT NULL DEFAULT TRUE,
    salvo_em               TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (usuario_id, edital_id),

    CONSTRAINT fk_favoritos_usuario
        FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_favoritos_edital
        FOREIGN KEY (edital_id) REFERENCES editais(id)
        ON DELETE CASCADE
);
