package br.edu.uepb.editais.config;

import br.edu.uepb.editais.edital.CampusUepb;
import br.edu.uepb.editais.edital.Edital;
import br.edu.uepb.editais.edital.EditalRepository;
import br.edu.uepb.editais.edital.ModalidadeEdital;
import br.edu.uepb.editais.edital.StatusEdital;
import br.edu.uepb.editais.forum.Categoria;
import br.edu.uepb.editais.forum.Comentario;
import br.edu.uepb.editais.forum.ComentarioRepository;
import br.edu.uepb.editais.forum.Postagem;
import br.edu.uepb.editais.forum.PostagemRepository;
import br.edu.uepb.editais.usuario.Perfil;
import br.edu.uepb.editais.usuario.Usuario;
import br.edu.uepb.editais.usuario.UsuarioRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Profile;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;
import java.time.LocalDate;

/**
 * Cria usuários, editais e postagens de teste ao subir a aplicação no perfil "dev".
 * NUNCA roda em produção (perfil "mysql").
 */
@Component
@Profile("dev")
public class DadosIniciaisDev implements CommandLineRunner {

    private static final Logger log = LoggerFactory.getLogger(DadosIniciaisDev.class);
    private static final String SENHA_PADRAO = "senha123";

    private final UsuarioRepository repository;
    private final EditalRepository editalRepository;
    private final PostagemRepository postagemRepository;
    private final ComentarioRepository comentarioRepository;
    private final PasswordEncoder passwordEncoder;

    public DadosIniciaisDev(UsuarioRepository repository,
                            EditalRepository editalRepository,
                            PostagemRepository postagemRepository,
                            ComentarioRepository comentarioRepository,
                            PasswordEncoder passwordEncoder) {
        this.repository = repository;
        this.editalRepository = editalRepository;
        this.postagemRepository = postagemRepository;
        this.comentarioRepository = comentarioRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public void run(String... args) {
        Usuario aluno = criar("Aluno Teste", "aluno@aluno.uepb.edu.br", Perfil.ALUNO);
        Usuario professor = criar("Professor Teste", "professor@servidor.uepb.edu.br", Perfil.PROFESSOR);
        Usuario admin = criar("Admin Teste", "admin@servidor.uepb.edu.br", Perfil.ADMIN);
        log.info("Usuários de teste disponíveis (senha: {}): aluno@aluno.uepb.edu.br, "
                + "professor@servidor.uepb.edu.br, admin@servidor.uepb.edu.br", SENHA_PADRAO);

        if (editalRepository.count() == 0) {
            criarEditaisDeExemplo(professor, admin);
        }

        if (postagemRepository.count() == 0) {
            criarPostagensDeExemplo(aluno, professor);
        }
    }

    private Usuario criar(String nome, String email, Perfil perfil) {
        if (repository.existsByEmail(email)) {
            return repository.findByEmail(email).orElseThrow();
        }
        return repository.save(new Usuario(nome, email, passwordEncoder.encode(SENHA_PADRAO), perfil));
    }

    private void criarEditaisDeExemplo(Usuario professor, Usuario admin) {
        editalRepository.save(new Edital(
                "001/2026",
                "PIBIC/CNPq/UEPB — Iniciação Científica 2026/2027",
                "Seleção de estudantes de graduação para projetos de iniciação científica com bolsas do CNPq e da UEPB.\n\n"
                        + "Requisitos: estar regularmente matriculado, possuir currículo Lattes atualizado e disponibilidade de 20h semanais.",
                ModalidadeEdital.PIBIC,
                CampusUepb.CAMP,
                new BigDecimal("700.00"),
                120,
                LocalDate.of(2026, 11, 1),
                LocalDate.of(2026, 12, 20),
                "https://uepb.edu.br/propesq/edital-001-2026",
                StatusEdital.ABERTO,
                admin));

        editalRepository.save(new Edital(
                "006/2026",
                "Estágio Não Obrigatório — NTI / Desenvolvimento Web",
                "Vagas para estudantes atuarem no desenvolvimento de sistemas acadêmicos em Java/Spring e suporte à infraestrutura da UEPB.",
                ModalidadeEdital.ESTAGIO,
                CampusUepb.CAMP,
                new BigDecimal("950.50"),
                8,
                LocalDate.of(2026, 11, 5),
                LocalDate.of(2026, 12, 15),
                "https://uepb.edu.br/nti/edital-006-2026",
                StatusEdital.ABERTO,
                professor));

        editalRepository.save(new Edital(
                "009/2026",
                "PIBEX — Inclusão Digital no Brejo Paraibano",
                "Bolsas de extensão universitária para oficinas de programação e robótica em escolas públicas de Guarabira.",
                ModalidadeEdital.PIBEX,
                CampusUepb.GUAR,
                new BigDecimal("700.00"),
                12,
                LocalDate.of(2026, 10, 20),
                LocalDate.of(2026, 12, 10),
                "https://uepb.edu.br/proex/edital-009-2026",
                StatusEdital.EM_ANALISE,
                professor));

        editalRepository.save(new Edital(
                "012/2026",
                "Monitoria Voluntária de Banco de Dados e POO",
                "Seleção de monitores voluntários para apoio às disciplinas de programação e modelagem de dados.",
                ModalidadeEdital.MONITORIA,
                CampusUepb.PATU,
                BigDecimal.ZERO,
                10,
                LocalDate.of(2026, 10, 1),
                LocalDate.of(2026, 11, 15),
                "https://uepb.edu.br/prograd/edital-012-2026",
                StatusEdital.RESULTADO,
                professor));
    }

    private void criarPostagensDeExemplo(Usuario aluno, Usuario professor) {
        postagemRepository.save(new Postagem(
                "Vaga de estágio em desenvolvimento web",
                "O laboratório de computação está com 2 vagas de estágio para alunos a partir do 4º período.\n\n"
                        + "Requisitos: conhecimento básico de Java e HTML.\n"
                        + "Interessados, comentem aqui ou falem comigo na coordenação.",
                Categoria.VAGA_ESTAGIO, professor));

        postagemRepository.save(new Postagem(
                "Bolsa PIBIC - projeto de análise de dados",
                "Procuro um(a) aluno(a) para bolsa de iniciação científica no projeto de análise de dados educacionais.",
                Categoria.BOLSA_PESQUISA, professor));

        Postagem duvida = postagemRepository.save(new Postagem(
                "Alguém sabe quando sai o resultado do edital de monitoria?",
                "Me inscrevi semana passada e ainda não vi nada no site. Alguém tem notícia?",
                Categoria.DUVIDA, aluno));

        comentarioRepository.save(new Comentario(
                "O resultado deve sair até o fim do mês, fique de olho no site da PRPGP.",
                duvida, professor));
    }
}
