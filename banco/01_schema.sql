-- ============================================================================
-- FIP — Fórum Integrado de Projetos (UEPB)
-- Entrega 3 — Script DDL (Criação do esquema do banco de dados)
-- SGBD alvo: MySQL 8.4 (InnoDB / utf8mb4)
-- ============================================================================

CREATE DATABASE IF NOT EXISTS portal_editais
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE portal_editais;

-- Remoção em ordem inversa de dependência para permitir execução limpa do zero
DROP TABLE IF EXISTS postagem_tag;
DROP TABLE IF EXISTS comentario;
DROP TABLE IF EXISTS postagem;
DROP TABLE IF EXISTS inscricao;
DROP TABLE IF EXISTS edital_curso;
DROP TABLE IF EXISTS edital;
DROP TABLE IF EXISTS usuario;
DROP TABLE IF EXISTS tag;
DROP TABLE IF EXISTS categoria_forum;
DROP TABLE IF EXISTS orgao_fomento;
DROP TABLE IF EXISTS curso;

-- ============================================================================
-- NÍVEL 0 — TABELAS INDEPENDENTES (sem chaves estrangeiras)
-- ============================================================================

CREATE TABLE curso (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    codigo VARCHAR(20) NOT NULL,
    nome VARCHAR(120) NOT NULL,
    campus VARCHAR(80) NOT NULL,
    nivel ENUM('GRADUACAO', 'TECNOLOGO', 'POS_GRADUACAO') NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT pk_curso PRIMARY KEY (id),
    CONSTRAINT uq_curso_codigo UNIQUE (codigo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE orgao_fomento (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    sigla VARCHAR(20) NOT NULL,
    nome VARCHAR(150) NOT NULL,
    email_contato VARCHAR(150) NOT NULL,
    tipo ENUM('PRO_REITORIA', 'AGENCIA_EXTERNA', 'CENTRO_ACADEMICO', 'COORDENACAO') NOT NULL,
    CONSTRAINT pk_orgao_fomento PRIMARY KEY (id),
    CONSTRAINT uq_orgao_fomento_sigla UNIQUE (sigla)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE categoria_forum (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    codigo VARCHAR(30) NOT NULL,
    nome VARCHAR(60) NOT NULL,
    descricao VARCHAR(255) NOT NULL,
    restrita_docente BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT pk_categoria_forum PRIMARY KEY (id),
    CONSTRAINT uq_categoria_forum_codigo UNIQUE (codigo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE tag (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    nome VARCHAR(40) NOT NULL,
    CONSTRAINT pk_tag PRIMARY KEY (id),
    CONSTRAINT uq_tag_nome UNIQUE (nome)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- NÍVEL 1 — DEPENDE APENAS DO NÍVEL 0
-- ============================================================================

CREATE TABLE usuario (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL,
    senha_hash VARCHAR(255) NOT NULL,
    perfil ENUM('ALUNO', 'PROFESSOR', 'ADMIN') NOT NULL,
    matricula VARCHAR(30) NULL,
    curso_id BIGINT UNSIGNED NULL,
    email_confirmado BOOLEAN NOT NULL DEFAULT FALSE,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_usuario PRIMARY KEY (id),
    CONSTRAINT uq_usuario_email UNIQUE (email),
    CONSTRAINT uq_usuario_matricula UNIQUE (matricula),
    CONSTRAINT fk_usuario_curso
        FOREIGN KEY (curso_id) REFERENCES curso (id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- NÍVEL 2 — DEPENDE DOS NÍVEIS 0 E 1
-- ============================================================================

CREATE TABLE edital (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    numero VARCHAR(30) NOT NULL,
    titulo VARCHAR(200) NOT NULL,
    resumo TEXT NOT NULL,
    modalidade ENUM('INICIACAO_CIENTIFICA', 'EXTENSAO', 'MONITORIA', 'AUXILIO_ESTUDANTIL', 'ESTAGIO') NOT NULL,
    valor_bolsa DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    total_vagas INT UNSIGNED NOT NULL,
    data_abertura DATE NOT NULL,
    data_encerramento DATE NOT NULL,
    data_resultado DATE NULL,
    status ENUM('RASCUNHO', 'ABERTO', 'EM_AVALIACAO', 'ENCERRADO', 'CANCELADO') NOT NULL DEFAULT 'RASCUNHO',
    url_documento VARCHAR(500) NULL,
    orgao_id BIGINT UNSIGNED NOT NULL,
    publicado_por_id BIGINT UNSIGNED NOT NULL,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_edital PRIMARY KEY (id),
    CONSTRAINT uq_edital_numero UNIQUE (numero),
    CONSTRAINT ck_edital_valor_bolsa CHECK (valor_bolsa >= 0.00),
    CONSTRAINT ck_edital_total_vagas CHECK (total_vagas > 0),
    CONSTRAINT ck_edital_datas CHECK (data_encerramento >= data_abertura),
    CONSTRAINT ck_edital_data_resultado CHECK (data_resultado IS NULL OR data_resultado >= data_encerramento),
    CONSTRAINT fk_edital_orgao
        FOREIGN KEY (orgao_id) REFERENCES orgao_fomento (id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_edital_publicado_por
        FOREIGN KEY (publicado_por_id) REFERENCES usuario (id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- NÍVEL 3 — DEPENDE DOS NÍVEIS 0, 1 E 2
-- ============================================================================

-- Tabela associativa N:N entre edital e curso (cursos elegíveis)
CREATE TABLE edital_curso (
    edital_id BIGINT UNSIGNED NOT NULL,
    curso_id BIGINT UNSIGNED NOT NULL,
    CONSTRAINT pk_edital_curso PRIMARY KEY (edital_id, curso_id),
    CONSTRAINT fk_edital_curso_edital
        FOREIGN KEY (edital_id) REFERENCES edital (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_edital_curso_curso
        FOREIGN KEY (curso_id) REFERENCES curso (id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela associativa N:N com atributos próprios entre edital e usuario (aluno)
CREATE TABLE inscricao (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    edital_id BIGINT UNSIGNED NOT NULL,
    aluno_id BIGINT UNSIGNED NOT NULL,
    protocolo VARCHAR(30) NOT NULL,
    status ENUM('PENDENTE', 'EM_ANALISE', 'APROVADA', 'LISTA_ESPERA', 'INDEFERIDA', 'CANCELADA') NOT NULL DEFAULT 'PENDENTE',
    nota_final DECIMAL(5, 2) NULL,
    observacao VARCHAR(500) NULL,
    inscrito_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_inscricao PRIMARY KEY (id),
    CONSTRAINT uq_inscricao_protocolo UNIQUE (protocolo),
    CONSTRAINT uq_inscricao_edital_aluno UNIQUE (edital_id, aluno_id),
    CONSTRAINT ck_inscricao_nota CHECK (nota_final IS NULL OR (nota_final >= 0.00 AND nota_final <= 10.00)),
    CONSTRAINT fk_inscricao_edital
        FOREIGN KEY (edital_id) REFERENCES edital (id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_inscricao_aluno
        FOREIGN KEY (aluno_id) REFERENCES usuario (id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE postagem (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    titulo VARCHAR(200) NOT NULL,
    conteudo TEXT NOT NULL,
    autor_id BIGINT UNSIGNED NOT NULL,
    categoria_id BIGINT UNSIGNED NOT NULL,
    edital_id BIGINT UNSIGNED NULL,
    valor_remuneracao DECIMAL(10, 2) NULL,
    -- Coluna desnormalizada controlada (sincronizada por triggers + camada de serviço)
    total_comentarios INT UNSIGNED NOT NULL DEFAULT 0,
    ativa BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT pk_postagem PRIMARY KEY (id),
    CONSTRAINT ck_postagem_remuneracao CHECK (valor_remuneracao IS NULL OR valor_remuneracao >= 0.00),
    CONSTRAINT fk_postagem_autor
        FOREIGN KEY (autor_id) REFERENCES usuario (id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_postagem_categoria
        FOREIGN KEY (categoria_id) REFERENCES categoria_forum (id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_postagem_edital
        FOREIGN KEY (edital_id) REFERENCES edital (id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- NÍVEL 4 — DEPENDE DO NÍVEL 3
-- ============================================================================

CREATE TABLE comentario (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    postagem_id BIGINT UNSIGNED NOT NULL,
    autor_id BIGINT UNSIGNED NOT NULL,
    conteudo TEXT NOT NULL,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT pk_comentario PRIMARY KEY (id),
    CONSTRAINT fk_comentario_postagem
        FOREIGN KEY (postagem_id) REFERENCES postagem (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_comentario_autor
        FOREIGN KEY (autor_id) REFERENCES usuario (id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela associativa N:N entre postagem e tag
CREATE TABLE postagem_tag (
    postagem_id BIGINT UNSIGNED NOT NULL,
    tag_id BIGINT UNSIGNED NOT NULL,
    CONSTRAINT pk_postagem_tag PRIMARY KEY (postagem_id, tag_id),
    CONSTRAINT fk_postagem_tag_postagem
        FOREIGN KEY (postagem_id) REFERENCES postagem (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_postagem_tag_tag
        FOREIGN KEY (tag_id) REFERENCES tag (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- ÍNDICES AUXILIARES PARA CONSULTAS FREQUENTES
-- ============================================================================

CREATE INDEX idx_edital_status_encerramento ON edital (status, data_encerramento);
CREATE INDEX idx_inscricao_status ON inscricao (edital_id, status);
CREATE INDEX idx_postagem_categoria_criado ON postagem (categoria_id, criado_em DESC);
CREATE INDEX idx_comentario_postagem_criado ON comentario (postagem_id, criado_em ASC);

-- ============================================================================
-- TRIGGERS DE SINCRONIA DA COLUNA DESNORMALIZADA (postagem.total_comentarios)
-- ============================================================================

CREATE TRIGGER trg_comentario_after_insert
AFTER INSERT ON comentario
FOR EACH ROW
UPDATE postagem
   SET total_comentarios = total_comentarios + 1
 WHERE id = NEW.postagem_id;

CREATE TRIGGER trg_comentario_after_delete
AFTER DELETE ON comentario
FOR EACH ROW
UPDATE postagem
   SET total_comentarios = GREATEST(total_comentarios - 1, 0)
 WHERE id = OLD.postagem_id;
