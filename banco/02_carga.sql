-- ============================================================================
-- FIP — Fórum Integrado de Projetos (UEPB)
-- Entrega 3 — Script de Carga de Dados de Teste (casos felizes + exceções)
-- Pré-requisito: executar banco/01_schema.sql antes deste script
-- ============================================================================

USE portal_editais;

-- 1. Cursos da UEPB
INSERT INTO curso (id, codigo, nome, campus, nivel, ativo) VALUES
(1, 'ADS-C1',   'Tecnologia em Análise e Desenvolvimento de Sistemas', 'Campus I - Campina Grande', 'TECNOLOGO',     TRUE),
(2, 'CC-C1',    'Ciência da Computação',                               'Campus I - Campina Grande', 'GRADUACAO',     TRUE),
(3, 'ESA-C1',   'Engenharia Sanitária e Ambiental',                    'Campus I - Campina Grande', 'GRADUACAO',     TRUE),
(4, 'MAT-C1',   'Licenciatura em Matemática',                          'Campus I - Campina Grande', 'GRADUACAO',     TRUE),
(5, 'PPGCC-C1', 'Mestrado em Ciência da Computação',                   'Campus I - Campina Grande', 'POS_GRADUACAO', TRUE);

-- 2. Órgãos emissores e agências de fomento
INSERT INTO orgao_fomento (id, sigla, nome, email_contato, tipo) VALUES
(1, 'PRPGP',   'Pró-Reitoria de Pós-Graduação e Pesquisa',           'prpgp@setor.uepb.edu.br',   'PRO_REITORIA'),
(2, 'PROEX',   'Pró-Reitoria de Extensão',                           'proex@setor.uepb.edu.br',   'PRO_REITORIA'),
(3, 'PROGRAD', 'Pró-Reitoria de Graduação',                          'prograd@setor.uepb.edu.br', 'PRO_REITORIA'),
(4, 'FAPESQ',  'Fundação de Apoio à Pesquisa do Estado da Paraíba',  'editais@fapesq.rpp.br',     'AGENCIA_EXTERNA');

-- 3. Categorias do fórum (alinhadas ao enum Categoria da aplicação)
INSERT INTO categoria_forum (id, codigo, nome, descricao, restrita_docente) VALUES
(1, 'DISCUSSAO',      'Discussão',        'Debates gerais sobre projetos, vida acadêmica e editais da UEPB.',       FALSE),
(2, 'DUVIDA',         'Dúvida',           'Perguntas sobre requisitos, prazos e documentação de editais.',          FALSE),
(3, 'VAGA_ESTAGIO',   'Vaga de estágio',  'Divulgação oficial de vagas de estágio supervisionado e remunerado.',    TRUE),
(4, 'BOLSA_PESQUISA', 'Bolsa / Pesquisa', 'Oportunidades de iniciação científica, grupos de pesquisa e bolsas.',    TRUE);

-- 4. Tags reutilizáveis do fórum
INSERT INTO tag (id, nome) VALUES
(1, 'pibic'),
(2, 'extensao'),
(3, 'monitoria'),
(4, 'estagio'),
(5, 'java'),
(6, 'documentacao'),
(7, 'voluntario');

-- 5. Usuários (inclui contas padrão do perfil dev no README + caso de exceção)
-- Nota: senha_hash contém hash BCrypt fictício de teste (equivalente à senha de desenvolvimento)
INSERT INTO usuario (id, nome, email, senha_hash, perfil, matricula, curso_id, email_confirmado, ativo, criado_em) VALUES
(1, 'Aluno Teste UEPB',                'aluno@aluno.uepb.edu.br',                   '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'ALUNO',     '2024100101',    1,    TRUE,  TRUE,  '2026-03-10 09:00:00'),
(2, 'Profa. Dra. Mariana Vasconcelos', 'professor@servidor.uepb.edu.br',            '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'PROFESSOR', 'SIAPE-1948201', NULL, TRUE,  TRUE,  '2026-02-15 14:20:00'),
(3, 'Administrador FIP',               'admin@servidor.uepb.edu.br',                '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'ADMIN',     'SIAPE-1000001', NULL, TRUE,  TRUE,  '2026-01-10 08:00:00'),
(4, 'Eugênio Genuíno Mota',            'eugenio.mota@aluno.uepb.edu.br',            '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'ALUNO',     '2024100215',    1,    TRUE,  TRUE,  '2026-03-12 10:15:00'),
(5, 'Davi Marinho Donato',             'davi.donato@aluno.uepb.edu.br',             '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'ALUNO',     '2024100238',    1,    TRUE,  TRUE,  '2026-03-12 10:30:00'),
(6, 'Camila Nóbrega Ferreira',         'camila.ferreira@aluno.uepb.edu.br',         '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'ALUNO',     '2023200412',    2,    TRUE,  TRUE,  '2026-03-18 16:45:00'),
(7, 'Prof. Me. Ricardo Albuquerque',   'ricardo.albuquerque@servidor.uepb.edu.br',  '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'PROFESSOR', 'SIAPE-2187340', NULL, TRUE,  TRUE,  '2026-02-20 11:05:00'),
-- CASO DE EXCEÇÃO: usuário desativado (egresso/desligado) e sem confirmação de e-mail, mantido por auditoria
(8, 'Lucas Pereira da Silva',          'lucas.pereira@aluno.uepb.edu.br',           '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'ALUNO',     '2021100089',    3,    FALSE, FALSE, '2026-03-01 13:10:00');

-- 6. Editais (inclui aberto, encerrado, voluntário sem bolsa, cancelado e rascunho)
INSERT INTO edital (
    id, numero, titulo, resumo, modalidade, valor_bolsa, total_vagas,
    data_abertura, data_encerramento, data_resultado, status, url_documento,
    orgao_id, publicado_por_id, criado_em
) VALUES
(
    1, 'EDITAL-PRPGP-01/2026',
    'Programa Institucional de Bolsas de Iniciação Científica (PIBIC 2026)',
    'Seleção de projetos de pesquisa científica com concessão de bolsas mensais para discentes de graduação da UEPB.',
    'INICIACAO_CIENTIFICA', 700.00, 30,
    '2026-08-01', '2026-09-15', '2026-10-05', 'ENCERRADO',
    'https://uepb.edu.br/editais/prpgp-01-2026.pdf',
    1, 2, '2026-07-25 10:00:00'
),
(
    2, 'EDITAL-PROEX-04/2026',
    'Fomento a Projetos de Extensão Tecnológica na Comunidade',
    'Apoio financeiro e bolsas de extensão para iniciativas de inclusão digital e desenvolvimento local no Agreste paraibano.',
    'EXTENSAO', 500.00, 15,
    '2026-11-01', '2026-12-10', '2026-12-20', 'ABERTO',
    'https://uepb.edu.br/editais/proex-04-2026.pdf',
    2, 7, '2026-10-28 15:30:00'
),
-- CASO DE EXCEÇÃO: edital de monitoria voluntária (valor_bolsa = 0.00) e data_resultado ainda não definida (NULL)
(
    3, 'EDITAL-PROGRAD-12/2026',
    'Seleção de Monitores Voluntários para Disciplinas de Computação e Matemática',
    'Chamada para atuação voluntária de monitoria acadêmica com certificação de horas complementares.',
    'MONITORIA', 0.00, 20,
    '2026-11-10', '2026-12-05', NULL, 'ABERTO',
    'https://uepb.edu.br/editais/prograd-12-2026.pdf',
    3, 2, '2026-11-05 09:40:00'
),
-- CASO DE EXCEÇÃO: edital cancelado após abertura, sem publicação de resultado
(
    4, 'EDITAL-FAPESQ-09/2026',
    'Chamada de Iniciação Tecnológica em Inteligência Artificial',
    'Edital suspenso e cancelado por contingenciamento orçamentário conforme retificação oficial da agência.',
    'INICIACAO_CIENTIFICA', 850.00, 10,
    '2026-09-10', '2026-10-01', NULL, 'CANCELADO',
    'https://fapesq.rpp.br/editais/chamada-09-2026-cancelada.pdf',
    4, 3, '2026-09-02 17:00:00'
),
-- CASO DE EXCEÇÃO: edital ainda em estágio de rascunho (sem PDF anexado)
(
    5, 'EDITAL-PROEX-08/2026',
    'Bolsa de Apoio a Laboratórios de Inovação Social (Minuta)',
    'Minuta em revisão interna pela Pró-Reitoria de Extensão para o primeiro semestre de 2027.',
    'EXTENSAO', 600.00, 8,
    '2027-01-15', '2027-02-20', '2027-03-05', 'RASCUNHO',
    NULL,
    2, 7, '2026-11-24 18:10:00'
);

-- 7. Cursos elegíveis por edital (N:N)
INSERT INTO edital_curso (edital_id, curso_id) VALUES
(1, 1), (1, 2), (1, 3), (1, 4),
(2, 1), (2, 2),
(3, 1), (3, 2), (3, 4),
(4, 1), (4, 2), (4, 5),
(5, 1);

-- 8. Inscrições em editais (casos felizes + indeferimento + lista de espera + cancelamento)
INSERT INTO inscricao (id, edital_id, aluno_id, protocolo, status, nota_final, observacao, inscrito_em) VALUES
(1, 1, 4, 'PROT-2026-0001', 'APROVADA',     9.40, 'Projeto aprovado com bolsa integral PIBIC.',                                   '2026-08-12 11:20:00'),
-- CASO DE EXCEÇÃO: candidato aprovado em cadastro de reserva (lista de espera)
(2, 1, 5, 'PROT-2026-0002', 'LISTA_ESPERA', 8.15, 'Classificado em lista de espera; sujeito a vacância de bolsa.',                '2026-08-14 15:05:00'),
-- CASO DE EXCEÇÃO: inscrição indeferida na triagem documental (nota_final NULL)
(3, 1, 6, 'PROT-2026-0003', 'INDEFERIDA',   NULL, 'Indeferida: histórico escolar anexado sem código de autenticação do SUAP.',    '2026-08-20 19:40:00'),
-- CASO DE EXCEÇÃO: inscrição cancelada de usuário posteriormente desativado
(4, 1, 8, 'PROT-2026-0004', 'CANCELADA',    NULL, 'Inscrição cancelada devido ao desligamento acadêmico do discente.',            '2026-08-22 08:55:00'),
(5, 2, 1, 'PROT-2026-0005', 'EM_ANALISE',   NULL, 'Documentação homologada; aguardando avaliação da banca.',                      '2026-11-12 14:10:00'),
(6, 2, 4, 'PROT-2026-0006', 'PENDENTE',     NULL, NULL,                                                                           '2026-11-25 16:30:00'),
(7, 3, 5, 'PROT-2026-0007', 'APROVADA',     9.00, 'Aprovado para monitoria voluntária de Banco de Dados.',                        '2026-11-18 10:00:00');

-- 9. Postagens do fórum (total_comentarios inicia em 0 e será sincronizado pelo trigger)
INSERT INTO postagem (
    id, titulo, conteudo, autor_id, categoria_id, edital_id,
    valor_remuneracao, ativa, criado_em
) VALUES
(
    1,
    'Dúvida sobre o histórico autenticado no Edital PIBIC 01/2026',
    'Pessoal, minha inscrição foi indeferida por causa da autenticação do histórico. Alguém sabe em qual menu do SUAP gera o PDF com QR Code?',
    6, 2, 1,
    NULL, TRUE, '2026-09-20 10:15:00'
),
(
    2,
    'Vaga de Estágio em Desenvolvimento Java / Spring Boot — NUTES UEPB',
    'Estamos selecionando 2 estagiários de ADS ou Ciência da Computação para atuar em sistemas de saúde digital. Carga horária de 20h semanais.',
    2, 3, NULL,
    1200.00, TRUE, '2026-11-08 09:30:00'
),
(
    3,
    'Bolsista de Extensão em Engenharia de Software (PROEX 04/2026)',
    'Aberto espaço na equipe do projeto de inclusão digital. Interessados devem se inscrever no edital PROEX 04/2026 e comentar abaixo para agendar entrevista.',
    7, 4, 2,
    500.00, TRUE, '2026-11-11 14:00:00'
),
(
    4,
    'Dicas para a seleção de monitoria voluntária de Banco de Dados',
    'Para quem vai tentar a monitoria voluntária (PROGRAD 12/2026), vale revisar normalização até 3FN e consultas com JOIN e agregações.',
    4, 1, 3,
    NULL, TRUE, '2026-11-15 18:20:00'
),
-- CASO DE EXCEÇÃO: vaga de estágio já encerrada/arquivada (ativa = FALSE) e sem comentários
(
    5,
    '[ENCERRADA] Estágio em Infraestrutura de Redes — Laboratório de Sistemas',
    'Vaga preenchida. Agradecemos a todos os estudantes que enviaram currículo para a seleção deste semestre.',
    2, 3, NULL,
    950.00, FALSE, '2026-10-02 11:00:00'
),
-- CASO DE EXCEÇÃO: postagem vinculada a edital CANCELADO e com 0 comentários
(
    6,
    'Haverá nova chamada da FAPESQ após o cancelamento do Edital 09/2026?',
    'Vi que o Edital FAPESQ 09/2026 foi cancelado. A coordenação já informou se os projetos submetidos poderão ser reaproveitados no próximo ciclo?',
    5, 2, 4,
    NULL, TRUE, '2026-11-26 16:45:00'
);

-- 10. Comentários no fórum (acionam automaticamente trg_comentario_after_insert)
INSERT INTO comentario (id, postagem_id, autor_id, conteudo, criado_em) VALUES
(1, 1, 2, 'No SUAP, acesse Ensino > Documentos > Emitir Histórico Escolar Oficial; o código de verificação sai automaticamente no rodapé.', '2026-09-20 11:05:00'),
(2, 1, 6, 'Muito obrigada, professora! Consegui emitir e vou guardar o arquivo correto para o próximo edital.',                           '2026-09-20 11:42:00'),
(3, 2, 1, 'Professora Mariana, alunos do 3º período de ADS já podem se candidatar à vaga do NUTES?',                                      '2026-11-08 13:15:00'),
(4, 2, 2, 'Sim! A partir do 3º período, desde que já tenham cursado Programação Orientada a Objetos.',                                     '2026-11-08 14:02:00'),
(5, 3, 5, 'Tenho muito interesse, professor Ricardo. Os encontros presenciais serão no turno da tarde?',                                   '2026-11-12 09:10:00'),
-- CASO DE EXCEÇÃO: comentário histórico publicado por usuário hoje inativo
(6, 4, 8, 'Fui monitor em semestres anteriores e recomendo também praticar restrições de integridade referencial no MySQL.',               '2026-11-16 08:30:00');

-- 11. Associação N:N entre postagens e tags
INSERT INTO postagem_tag (postagem_id, tag_id) VALUES
(1, 1), (1, 6),
(2, 4), (2, 5),
(3, 2),
(4, 3), (4, 7),
(5, 4),
(6, 1), (6, 6);
