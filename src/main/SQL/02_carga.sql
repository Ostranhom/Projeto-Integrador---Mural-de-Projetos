-- ============================================================================
-- FIP — Fórum Integrado de Projetos (UEPB)
-- Arquivo: 02_carga.sql (Carga de dados fictícios de teste)
-- Inclui: ~20 registros por tabela, variedade de perfis/categorias/status e
-- casos de exceção (usuário inativo, usuário sem postagem, edital cancelado,
-- edital voluntário com bolsa R$ 0,00, postagem sem comentário, nomes com acento).
-- ============================================================================

-- Limpa dados anteriores na ordem inversa das dependências (caso rodado isoladamente)
DELETE FROM editais_favoritos;
DELETE FROM comentarios;
DELETE FROM postagens;
DELETE FROM editais;
DELETE FROM usuarios;

-- ----------------------------------------------------------------------------
-- 1. USUÁRIOS (20 linhas: alunos, professores, admins, ativos e inativos)
-- Senha fictícia de teste (hash BCrypt para "senha123")
-- ----------------------------------------------------------------------------
INSERT INTO usuarios (id, nome, email, senha, perfil, ativo, criado_em) VALUES
(1,  'Admin Sistema FIP',                'admin@servidor.uepb.edu.br',             '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'ADMIN',     TRUE,  '2026-08-01 08:00:00'),
(2,  'Conceição d''Ávila Assunção',      'conceicao.assuncao@servidor.uepb.edu.br','{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'ADMIN',     TRUE,  '2026-08-02 09:15:00'),
(3,  'Prof. Dr. João Félix Araújo',      'joao.araujo@servidor.uepb.edu.br',       '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'PROFESSOR', TRUE,  '2026-08-05 10:30:00'),
(4,  'Profa. Dra. Heloísa Mendonça',     'heloisa.mendonca@servidor.uepb.edu.br',  '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'PROFESSOR', TRUE,  '2026-08-06 14:20:00'),
(5,  'Prof. Me. Sérgio Albuquerque',     'sergio.albuquerque@servidor.uepb.edu.br','{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'PROFESSOR', TRUE,  '2026-08-08 11:00:00'),
(6,  'Profa. Dra. Lívia Nóbrega Galvão', 'livia.galvao@servidor.uepb.edu.br',      '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'PROFESSOR', TRUE,  '2026-08-10 16:45:00'),
(7,  'Prof. Dr. Otávio Bezerra Simões',  'otavio.simoes@servidor.uepb.edu.br',     '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'PROFESSOR', TRUE,  '2026-08-12 08:50:00'),
-- Caso de exceção: professor com conta desativada (afastamento/aposentadoria)
(8,  'Prof. Estevão Lourenço (Inativo)', 'estevao.lourenco@servidor.uepb.edu.br',  '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'PROFESSOR', FALSE, '2026-08-15 13:10:00'),
-- Caso de exceção: professora cadastrada que nunca publicou nem comentou nada
(9,  'Profa. Cecília Gouveia Queiroz',   'cecilia.queiroz@servidor.uepb.edu.br',   '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'PROFESSOR', TRUE,  '2026-08-18 17:00:00'),
(10, 'Ítalo Cauã Magalhães',             'italo.magalhaes@aluno.uepb.edu.br',      '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'ALUNO',     TRUE,  '2026-09-01 09:00:00'),
(11, 'Ana Beatriz Gonçalves',            'ana.goncalves@aluno.uepb.edu.br',        '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'ALUNO',     TRUE,  '2026-09-02 10:12:00'),
(12, 'Matheus Henrique Dantas',          'matheus.dantas@aluno.uepb.edu.br',       '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'ALUNO',     TRUE,  '2026-09-03 15:30:00'),
(13, 'Júlia Vitória Cavalcanti',         'julia.cavalcanti@aluno.uepb.edu.br',     '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'ALUNO',     TRUE,  '2026-09-05 18:40:00'),
(14, 'Rafael Ângelo Medeiros',           'rafael.medeiros@aluno.uepb.edu.br',      '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'ALUNO',     TRUE,  '2026-09-07 11:25:00'),
(15, 'Letícia Fátima Toscano',           'leticia.toscano@aluno.uepb.edu.br',      '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'ALUNO',     TRUE,  '2026-09-10 14:05:00'),
(16, 'Gabrielly Suassuna Vilar',         'gabrielly.vilar@aluno.uepb.edu.br',      '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'ALUNO',     TRUE,  '2026-09-12 19:50:00'),
(17, 'Vinícius Palmeira Borborema',      'vinicius.borborema@aluno.uepb.edu.br',   '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'ALUNO',     TRUE,  '2026-09-15 08:15:00'),
(18, 'Thayná Ramalho Trindade',          'thayna.trindade@aluno.uepb.edu.br',      '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'ALUNO',     TRUE,  '2026-09-20 12:30:00'),
-- Caso de exceção: aluno com matrícula trancada / conta desativada
(19, 'Breno Uchôa Wanderley (Inativo)',  'breno.wanderley@aluno.uepb.edu.br',      '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'ALUNO',     FALSE, '2026-09-25 16:00:00'),
-- Caso de exceção: aluno recém-cadastrado sem nenhuma postagem, comentário ou favorito
(20, 'Mirella Espíndola Pequeno',        'mirella.pequeno@aluno.uepb.edu.br',      '{bcrypt}$2a$10$7EqJtq98hPqEX7fNZaFWoOHi6M4.ce3/7Y3x9z6J.F7x0x0x0x0x0', 'ALUNO',     TRUE,  '2026-11-18 09:00:00');

-- ----------------------------------------------------------------------------
-- 2. EDITAIS (20 linhas: todas as modalidades, campi, status e faixas de bolsa)
-- ----------------------------------------------------------------------------
INSERT INTO editais (
    id, numero_edital, titulo, descricao, modalidade, campus,
    valor_bolsa, quantidade_vagas, data_abertura, data_encerramento,
    link_oficial, status, publicado_por_id, criado_em
) VALUES
(1,  '001/2026', 'PIBIC/CNPq/UEPB — Cota 2026/2027',
     'Seleção de projetos de iniciação científica com bolsas remuneradas do CNPq e da UEPB para todas as áreas do conhecimento.',
     'PIBIC', 'CAMP', 700.00, 120, '2026-08-10', '2026-09-30',
     'https://uepb.edu.br/propesq/edital-001-2026', 'RESULTADO', 1, '2026-08-10 09:00:00'),

(2,  '002/2026', 'PIBIC Voluntário (PIV) — Cota 2026/2027',
     'Cadastro de planos de trabalho de iniciação científica voluntária (sem remuneração financeira) com certificação oficial.',
     'PIBIC', 'CAMP', 0.00, 80, '2026-08-15', '2026-10-15',
     'https://uepb.edu.br/propesq/edital-002-2026', 'ENCERRADO', 1, '2026-08-15 10:00:00'),

(3,  '003/2026', 'PIBEX — Programa Institucional de Bolsas de Extensão',
     'Apoio a projetos de extensão universitária voltados ao desenvolvimento social e comunitário no interior da Paraíba.',
     'PIBEX', 'CAMP', 700.00, 95, '2026-09-01', '2026-10-20',
     'https://uepb.edu.br/proex/edital-003-2026', 'EM_ANALISE', 2, '2026-09-01 08:30:00'),

(4,  '004/2026', 'Monitoria Acadêmica — Centro de Ciências e Tecnologia (CCT)',
     'Seleção de monitores remunerados para disciplinas de Algoritmos, Estrutura de Dados, Banco de Dados e Cálculo.',
     'MONITORIA', 'CAMP', 450.00, 35, '2026-09-05', '2026-09-25',
     'https://uepb.edu.br/prograd/edital-004-2026', 'ENCERRADO', 3, '2026-09-05 11:00:00'),

(5,  '005/2026', 'Monitoria Voluntária — Campus VII (Patos)',
     'Vagas de monitoria não remunerada para os cursos de Computação e Administração do Campus de Patos.',
     'MONITORIA', 'PATU', 0.00, 20, '2026-09-10', '2026-10-05',
     'https://uepb.edu.br/prograd/edital-005-2026', 'ENCERRADO', 4, '2026-09-10 14:00:00'),

(6,  '006/2026', 'Estágio Não Obrigatório — NTI / Reitoria UEPB',
     'Seleção de estagiários de Desenvolvimento Web (Java/Spring) e Suporte a Redes para atuar na Coordenadoria de TI.',
     'ESTAGIO', 'CAMP', 950.50, 8, '2026-10-01', '2026-11-30',
     'https://uepb.edu.br/nti/edital-006-2026', 'ABERTO', 3, '2026-10-01 09:30:00'),

-- Caso de exceção: edital CANCELADO por retificação orçamentária
(7,  '007/2026', 'Edital de Apoio a Laboratórios Multiusuários (Cancelado)',
     'Edital cancelado pela pró-reitoria para reformulação do cronograma e readequação das rubricas de custeio.',
     'PIBIC', 'CAMP', 1200.00, 10, '2026-10-02', '2026-10-30',
     'https://uepb.edu.br/propesq/edital-007-2026', 'CANCELADO', 1, '2026-10-02 10:00:00'),

(8,  '008/2026', 'PIBIC Ensino Médio e Técnico — Campus II (Lagoa Seca)',
     'Bolsas de iniciação científica júnior para projetos de agroecologia e tecnologia agrícola.',
     'PIBIC', 'LAGO', 300.00, 15, '2026-10-05', '2026-11-25',
     'https://uepb.edu.br/propesq/edital-008-2026', 'ABERTO', 5, '2026-10-05 13:15:00'),

(9,  '009/2026', 'Extensão Tecnológica — Inclusão Digital no Brejo Paraibano',
     'Seleção de bolsistas de extensão para oficinas de programação e robótica em escolas públicas de Guarabira.',
     'PIBEX', 'GUAR', 700.00, 12, '2026-10-10', '2026-11-28',
     'https://uepb.edu.br/proex/edital-009-2026', 'ABERTO', 6, '2026-10-10 15:00:00'),

(10, '010/2026', 'Mestrado em Ciência e Tecnologia Ambiental (PPGCTA)',
     'Processo seletivo para ingresso de discentes regulares e concessão de bolsas CAPES/FAPESQ.',
     'POS_GRADUACAO', 'CAMP', 2100.00, 14, '2026-10-12', '2026-12-10',
     'https://uepb.edu.br/prpgp/edital-010-2026', 'ABERTO', 4, '2026-10-12 09:00:00'),

(11, '011/2026', 'Estágio em Ciência de Dados e IA — Lab. de Inovação',
     'Bolsas de estágio em parceria com a FAPESQ para análise de dados educacionais da rede estadual.',
     'ESTAGIO', 'CAMP', 1150.75, 6, '2026-10-15', '2026-11-29',
     'https://uepb.edu.br/inovacao/edital-011-2026', 'ABERTO', 3, '2026-10-15 11:45:00'),

(12, '012/2026', 'Monitoria de Programação Orientada a Objetos — Campus VI (Monteiro)',
     'Seleção de monitores bolsistas e voluntários para o curso de Análise e Desenvolvimento de Sistemas em Monteiro.',
     'MONITORIA', 'MONS', 450.00, 5, '2026-10-18', '2026-11-22',
     'https://uepb.edu.br/prograd/edital-012-2026', 'ABERTO', 7, '2026-10-18 16:20:00'),

(13, '013/2026', 'PIBIC Ações Afirmativas — Cota 2026/2027',
     'Bolsas de iniciação científica destinadas a estudantes ingressantes por políticas de ações afirmativas.',
     'PIBIC', 'CAMP', 700.00, 40, '2026-10-20', '2026-12-05',
     'https://uepb.edu.br/propesq/edital-013-2026', 'ABERTO', 1, '2026-10-20 08:00:00'),

(14, '014/2026', 'Extensão Cultural e Memória do Sertão — Campus IV (Catolé do Rocha)',
     'Bolsas de extensão para digitalização de acervos históricos e culturais do sertão paraibano.',
     'PIBEX', 'CATU', 700.00, 8, '2026-10-22', '2026-11-20',
     'https://uepb.edu.br/proex/edital-014-2026', 'EM_ANALISE', 2, '2026-10-22 10:10:00'),

(15, '015/2026', 'Estágio em Desenvolvimento Mobile e Acessibilidade — Campus V (João Pessoa)',
     'Vagas para estudantes desenvolverem aplicativos acessíveis para atendimento ao cidadão.',
     'ESTAGIO', 'JPES', 1000.00, 4, '2026-10-25', '2026-12-01',
     'https://uepb.edu.br/estagio/edital-015-2026', 'ABERTO', 6, '2026-10-25 14:30:00'),

(16, '016/2026', 'Saúde Coletiva na Comunidade — Campus VIII (Araruna)',
     'Projeto de extensão interdisciplinar com atendimento preventivo e educação em saúde.',
     'PIBEX', 'ARAR', 700.00, 10, '2026-10-28', '2026-11-30',
     'https://uepb.edu.br/proex/edital-016-2026', 'ABERTO', 5, '2026-10-28 09:40:00'),

(17, '017/2026', 'Especialização em Engenharia de Software Aplicada',
     'Seleção para pós-graduação lato sensu gratuita voltada a graduados em cursos de Computação e áreas afins.',
     'POS_GRADUACAO', 'CAMP', 0.00, 45, '2026-11-01', '2026-12-15',
     'https://uepb.edu.br/prpgp/edital-017-2026', 'ABERTO', 3, '2026-11-01 08:00:00'),

-- Caso de exceção: segundo edital cancelado por duplicidade de publicação
(18, '018/2026', 'Seleção Simplificada de Bolsistas de Apoio Técnico (Cancelado)',
     'Cancelado por ter sido substituído pelo Edital 019/2026 com ampliação do quadro de vagas.',
     'ESTAGIO', 'CAMP', 800.00, 0, '2026-11-03', '2026-11-03',
     'https://uepb.edu.br/prograd/edital-018-2026', 'CANCELADO', 2, '2026-11-03 11:00:00'),

(19, '019/2026', 'Seleção de Bolsistas de Apoio Técnico a Laboratórios de Informática',
     'Edital retificado com 12 vagas para manutenção preventiva e suporte aos laboratórios de ensino.',
     'ESTAGIO', 'CAMP', 850.00, 12, '2026-11-04', '2026-12-04',
     'https://uepb.edu.br/prograd/edital-019-2026', 'ABERTO', 2, '2026-11-04 09:00:00'),

-- Caso de exceção: edital recém-lançado sem nenhuma postagem nem favorito vinculado
(20, '020/2026', 'Iniciação Tecnológica e Inovação (PIBITI/CNPq) 2026/2027',
     'Bolsas voltadas ao desenvolvimento de software, patentes e soluções tecnológicas aplicadas.',
     'PIBIC', 'CAMP', 700.00, 25, '2026-11-18', '2026-12-20',
     'https://uepb.edu.br/propesq/edital-020-2026', 'ABERTO', 1, '2026-11-18 08:00:00');

-- ----------------------------------------------------------------------------
-- 3. POSTAGENS DO FÓRUM (20 linhas: todas as categorias, com e sem edital_id,
-- com e sem edição posterior)
-- ----------------------------------------------------------------------------
INSERT INTO postagens (id, titulo, conteudo, categoria, autor_id, edital_id, criado_em, editado_em) VALUES
(1,  'Vaga de estágio em desenvolvimento web (Java + Spring Boot)',
     'O laboratório do CCT está selecionando 2 estagiários a partir do 4º período para atuar no portal acadêmico. Requisitos: Java, HTML/CSS e SQL básico.',
     'VAGA_ESTAGIO', 3, 6, '2026-10-02 10:00:00', NULL),

(2,  'Bolsa PIBIC — Projeto de Análise de Dados Educacionais na Paraíba',
     'Procuro estudante com interesse em SQL e Python para plano de trabalho aprovado na cota 2026/2027. Carga horária de 20h semanais.',
     'BOLSA_PESQUISA', 4, 1, '2026-10-03 14:20:00', '2026-10-04 09:10:00'),

(3,  'Alguém sabe quando sai a homologação das inscrições do PIBEX?',
     'Submeti a documentação do nosso grupo na semana passada pelo sistema e o status ainda aparece em análise.',
     'DUVIDA', 10, 3, '2026-10-05 16:40:00', NULL),

(4,  'Dicas para a prova prática da monitoria de Banco de Dados',
     'Pessoal que já fez a seleção de monitoria nos semestres anteriores: a prova cobra mais modelagem ER ou consultas SQL com JOIN e GROUP BY?',
     'DISCUSSAO', 11, 4, '2026-10-06 11:15:00', NULL),

(5,  'Vaga de estágio em Redes e Infraestrutura — NTI Reitoria',
     'Temos 3 vagas abertas pelo Edital 006/2026 para o turno da manhã. Excelente oportunidade para quem curte Linux, Docker e segurança.',
     'VAGA_ESTAGIO', 5, 6, '2026-10-08 09:00:00', NULL),

(6,  'Bolsa de Extensão — Oficinas de Robótica em Guarabira (Campus III)',
     'Buscamos 2 alunos do curso de Computação para atuar nas oficinas em escolas estaduais pelo Edital 009/2026.',
     'BOLSA_PESQUISA', 6, 9, '2026-10-11 15:30:00', NULL),

(7,  'Posso acumular bolsa de Monitoria com estágio não obrigatório?',
     'Passei na seleção de estágio externo e gostaria de saber se o regimento da UEPB permite manter a monitoria remunerada ou apenas a voluntária.',
     'DUVIDA', 12, NULL, '2026-10-13 18:05:00', NULL),

(8,  'Experiência no PIBIC Voluntário: vale a pena para o currículo e mestrado?',
     'Estou pensando em entrar como voluntário neste semestre. Conta pontuação na seleção do mestrado da UEPB?',
     'DISCUSSAO', 13, 2, '2026-10-14 20:10:00', NULL),

(9,  'Bolsa FAPESQ — Iniciação em Ciência de Dados e Inteligência Artificial',
     'Seleção aberta pelo Edital 011/2026! Bolsa de R$ 1.150,75 para estudantes com bom domínio de bancos de dados relacionais.',
     'BOLSA_PESQUISA', 3, 11, '2026-10-16 10:00:00', '2026-10-17 08:30:00'),

(10, 'O Edital 007/2026 foi cancelado mesmo? Como ficam as propostas enviadas?',
     'Vi que o status mudou para CANCELADO hoje cedo. Teremos que reenviar tudo quando sair o novo edital?',
     'DUVIDA', 14, 7, '2026-10-18 13:45:00', NULL),

(11, 'Vaga para monitoria de POO no Campus VI (Monteiro)',
     'Inscrições abertas até 22/11 para alunos que concluíram Programação Orientada a Objetos com média igual ou superior a 7,0.',
     'VAGA_ESTAGIO', 7, 12, '2026-10-19 17:00:00', NULL),

(12, 'Grupo de estudos para a seleção do Mestrado PPGCTA',
     'Estamos montando um grupo no Discord/WhatsApp para discutir a bibliografia do Edital 010/2026. Quem tiver interesse, comente abaixo!',
     'DISCUSSAO', 15, 10, '2026-10-21 19:20:00', NULL),

(13, 'Quais documentos comprovam ingresso por Ações Afirmativas no Edital 013/2026?',
     'A certidão emitida pelo controle acadêmico no SUAP já serve como comprovante para a inscrição do PIBIC?',
     'DUVIDA', 16, 13, '2026-10-23 09:50:00', NULL),

(14, 'Vaga em projeto Mobile com Flutter e Acessibilidade (João Pessoa)',
     'Procuramos estudantes do Campus V interessados em desenvolvimento mobile multiplataforma. Bolsa de R$ 1.000,00.',
     'VAGA_ESTAGIO', 6, 15, '2026-10-26 14:00:00', NULL),

(15, 'Organização dos repositórios Git para os projetos integradores deste semestre',
     'Compartilhando boas práticas de estruturação de pastas (/sql, /src, README.md) para as entregas das disciplinas de projeto.',
     'DISCUSSAO', 17, NULL, '2026-10-29 21:00:00', '2026-10-30 10:15:00'),

(16, 'Bolsa de Apoio Técnico aos Laboratórios — Edital 019/2026 (substitui o 018)',
     'Atenção: quem tentou se inscrever no edital 018 deve refazer a inscrição pelo Edital 019/2026, que agora conta com 12 vagas.',
     'VAGA_ESTAGIO', 5, 19, '2026-11-05 08:40:00', NULL),

(17, 'Como emitir o currículo Lattes atualizado para anexar na inscrição?',
     'Alguém tem um passo a passo rápido de como exportar o PDF do Lattes sem dar erro de validação no formulário da PROPESQ?',
     'DUVIDA', 18, NULL, '2026-11-08 16:10:00', NULL),

(18, 'Bolsas PIBITI/CNPq para desenvolvimento de software e registro de patente',
     'Tenho 2 planos de trabalho aprovados na área de sistemas web. Interessados em concorrer pelo Edital 020/2026, entrem em contato.',
     'BOLSA_PESQUISA', 4, 20, '2026-11-18 10:30:00', NULL),

-- Casos de exceção: postagens recentes ainda SEM nenhum comentário
(19, 'Dúvida sobre carga horária semanal da Especialização em Engenharia de Software',
     'As aulas do Edital 017/2026 serão concentradas às sextas e sábados ou distribuídas durante a semana à noite?',
     'DUVIDA', 10, 17, '2026-11-18 15:00:00', NULL),

(20, 'Sugestão de melhorias para o portal FIP na próxima versão',
     'Seria muito útil receber alerta por e-mail sempre que um edital favoritado mudar de status para RESULTADO.',
     'DISCUSSAO', 11, NULL, '2026-11-18 18:00:00', NULL);

-- ----------------------------------------------------------------------------
-- 4. COMENTÁRIOS (20 linhas distribuídas entre as postagens 1 a 18)
-- ----------------------------------------------------------------------------
INSERT INTO comentarios (id, texto, postagem_id, autor_id, criado_em) VALUES
(1,  'Professor João, alunos do 3º período que já concluíram POO e Banco de Dados podem participar da seleção?', 1, 10, '2026-10-02 11:30:00'),
(2,  'Podem sim, Ítalo! O importante é ter disponibilidade de 20h semanais e domínio básico de Java e SQL.', 1, 3, '2026-10-02 14:05:00'),
(3,  'Acabei de enviar meu currículo e histórico acadêmico para o e-mail da coordenadoria. Obrigado!', 1, 12, '2026-10-02 16:20:00'),
(4,  'Professora Heloísa, a seleção será por entrevista ou análise de histórico?', 2, 11, '2026-10-03 17:00:00'),
(5,  'Farei uma breve entrevista prática sobre consultas SQL na quinta-feira às 14h no laboratório.', 2, 4, '2026-10-04 08:50:00'),
(6,  'A PROEX informou hoje que a lista preliminar sai até sexta-feira no portal oficial.', 3, 2, '2026-10-06 09:15:00'),
(7,  'Fiz a prova no semestre passado! Caiu criação de tabelas com FOREIGN KEY, INSERT e três questões de SELECT.', 4, 14, '2026-10-06 13:40:00'),
(8,  'Excelente dica, Rafael! Vou revisar a parte de restrições NOT NULL, UNIQUE e ON DELETE RESTRICT.', 4, 11, '2026-10-06 15:10:00'),
(9,  'O turno da manhã é das 8h às 12h? Tenho aula apenas à noite no curso de ADS.', 5, 17, '2026-10-08 11:20:00'),
(10, 'Exatamente, Vinícius! Das 8h às 12h, perfeito para quem estuda no turno noturno.', 5, 5, '2026-10-08 14:00:00'),
(11, 'Que projeto incrível! Sou de Guarabira e já participei de oficinas de Arduino no ensino médio.', 6, 13, '2026-10-11 18:30:00'),
(12, 'Pelas normas atuais, duas bolsas remuneradas não podem ser acumuladas, mas você pode manter a monitoria como voluntário.', 7, 3, '2026-10-14 08:25:00'),
(13, 'Com certeza vale! O certificado do PIV tem o mesmo peso acadêmico do PIBIC remunerado no barema do mestrado.', 8, 4, '2026-10-15 10:40:00'),
(14, 'Professor, o projeto vai utilizar dados reais ou bases públicas anonimizadas do INEP?', 9, 15, '2026-10-16 14:50:00'),
(15, 'Usaremos microdados públicos do INEP totalmente anonimizados, seguindo a LGPD.', 9, 3, '2026-10-16 16:15:00'),
(16, 'As propostas já enviadas ficam salvas no sistema, mas será preciso confirmar a submissão quando o novo edital abrir.', 10, 1, '2026-10-18 16:00:00'),
(17, 'Vou divulgar no grupo da turma de ADS de Monteiro! Vários colegas estavam esperando essa monitoria.', 11, 16, '2026-10-19 19:00:00'),
(18, 'Tenho interesse no grupo de estudos! Já separei os artigos da prova escrita dos últimos três anos.', 12, 18, '2026-10-22 08:30:00'),
(19, 'Sim, Gabrielly! O histórico ou declaração emitida pelo SUAP com a modalidade de ingresso é aceito normalmente.', 13, 1, '2026-10-23 11:15:00'),
(20, 'Para o Lattes não dar erro, exporte em modo "Completo" e salve usando a opção "Imprimir -> Salvar como PDF" do navegador.', 17, 10, '2026-11-08 18:45:00');

-- ----------------------------------------------------------------------------
-- 5. EDITAIS FAVORITOS — Tabela de ligação Muitos-para-Muitos (20 linhas)
-- ----------------------------------------------------------------------------
INSERT INTO editais_favoritos (usuario_id, edital_id, notificar_atualizacoes, salvo_em) VALUES
(10, 1,  TRUE,  '2026-09-02 10:00:00'),
(10, 6,  TRUE,  '2026-10-01 12:00:00'),
(10, 11, TRUE,  '2026-10-15 15:00:00'),
(11, 1,  TRUE,  '2026-09-03 11:20:00'),
(11, 4,  FALSE, '2026-09-06 09:30:00'),
(11, 6,  TRUE,  '2026-10-02 14:10:00'),
(12, 6,  TRUE,  '2026-10-02 16:25:00'),
(12, 19, TRUE,  '2026-11-04 10:00:00'),
(13, 2,  FALSE, '2026-09-08 19:00:00'),
(13, 9,  TRUE,  '2026-10-11 18:35:00'),
(14, 4,  FALSE, '2026-09-07 14:00:00'),
(14, 7,  TRUE,  '2026-10-03 08:45:00'),
(15, 10, TRUE,  '2026-10-12 17:30:00'),
(15, 11, TRUE,  '2026-10-16 15:00:00'),
(16, 12, TRUE,  '2026-10-19 19:05:00'),
(16, 13, TRUE,  '2026-10-21 10:40:00'),
(17, 6,  TRUE,  '2026-10-08 11:25:00'),
(17, 17, TRUE,  '2026-11-02 09:15:00'),
(18, 10, TRUE,  '2026-10-22 08:35:00'),
(3,  11, FALSE, '2026-10-15 12:00:00');
