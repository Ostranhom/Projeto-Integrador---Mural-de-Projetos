package br.edu.uepb.editais.edital;

import br.edu.uepb.editais.auth.UsuarioLogado;
import br.edu.uepb.editais.usuario.UsuarioRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.test.web.servlet.MockMvc;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.not;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.csrf;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.user;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.model;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.redirectedUrl;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.redirectedUrlPattern;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
class EditalFluxoTest {

    @Autowired
    MockMvc mvc;

    @Autowired
    UsuarioRepository usuarioRepository;

    @Autowired
    EditalRepository editalRepository;

    private UsuarioLogado logado(String email) {
        return new UsuarioLogado(usuarioRepository.findByEmail(email).orElseThrow());
    }

    private UsuarioLogado aluno() {
        return logado("aluno@aluno.uepb.edu.br");
    }

    private UsuarioLogado professor() {
        return logado("professor@servidor.uepb.edu.br");
    }

    private UsuarioLogado admin() {
        return logado("admin@servidor.uepb.edu.br");
    }

    @Test
    void inicioEListaDeEditaisSaoPublicosEContemElementosDeAcessibilidade() throws Exception {
        mvc.perform(get("/"))
                .andExpect(status().isOk())
                .andExpect(content().string(containsString("Pular para o conteúdo principal")))
                .andExpect(content().string(containsString("id=\"conteudo-principal\"")))
                .andExpect(content().string(containsString("aria-controls=\"menu-principal\"")))
                .andExpect(content().string(containsString("PIBIC/CNPq/UEPB")));

        mvc.perform(get("/editais"))
                .andExpect(status().isOk())
                .andExpect(content().string(containsString("PIBIC/CNPq/UEPB")))
                .andExpect(content().string(containsString("aria-current=\"page\"")));
    }

    @Test
    void filtraEditaisPorModalidadeStatusEBusca() throws Exception {
        mvc.perform(get("/editais").param("modalidade", "MONITORIA"))
                .andExpect(status().isOk())
                .andExpect(content().string(containsString("Monitoria Voluntária")))
                .andExpect(content().string(not(containsString("PIBIC/CNPq/UEPB"))));

        mvc.perform(get("/editais").param("busca", "Guarabira"))
                .andExpect(status().isOk())
                .andExpect(content().string(containsString("Inclusão Digital")))
                .andExpect(content().string(not(containsString("NTI / Desenvolvimento Web"))));
    }

    @Test
    void detalheDoEditalEhPublicoEInexistenteDa404() throws Exception {
        Long id = editalRepository.findAllByOrderByDataAberturaDescIdDesc().getFirst().getId();
        mvc.perform(get("/editais/" + id))
                .andExpect(status().isOk())
                .andExpect(content().string(containsString("Abrir página oficial do edital")));

        mvc.perform(get("/editais/999999"))
                .andExpect(status().isNotFound());
    }

    @Test
    void alunoNaoPodeAcessarOuCriarEdital() throws Exception {
        mvc.perform(get("/editais/novo").with(user(aluno())))
                .andExpect(status().isForbidden());

        mvc.perform(post("/editais/novo").with(csrf()).with(user(aluno()))
                        .param("numeroEdital", "999/2026")
                        .param("titulo", "Edital não autorizado")
                        .param("descricao", "Teste")
                        .param("modalidade", "PIBIC")
                        .param("campus", "CAMP")
                        .param("valorBolsa", "700.00")
                        .param("quantidadeVagas", "5")
                        .param("dataAbertura", "2026-11-01")
                        .param("dataEncerramento", "2026-12-01")
                        .param("linkOficial", "https://uepb.edu.br/teste")
                        .param("status", "ABERTO"))
                .andExpect(status().isForbidden());
    }

    @Test
    void professorCriaEditaEExcluiEditalEValidaDatas() throws Exception {
        // Data de encerramento anterior à abertura deve ser recusada com erro no campo
        mvc.perform(post("/editais/novo").with(csrf()).with(user(professor()))
                        .param("numeroEdital", "050/2026")
                        .param("titulo", "Edital com datas trocadas")
                        .param("descricao", "Descrição válida")
                        .param("modalidade", "PIBIC")
                        .param("campus", "CAMP")
                        .param("valorBolsa", "700.00")
                        .param("quantidadeVagas", "3")
                        .param("dataAbertura", "2026-12-10")
                        .param("dataEncerramento", "2026-12-01")
                        .param("linkOficial", "https://uepb.edu.br/edital-050")
                        .param("status", "ABERTO"))
                .andExpect(status().isOk())
                .andExpect(model().attributeHasFieldErrors("form", "dataEncerramento"))
                .andExpect(content().string(containsString("aria-invalid=\"true\"")));

        // Cadastro válido
        mvc.perform(post("/editais/novo").with(csrf()).with(user(professor()))
                        .param("numeroEdital", "050/2026")
                        .param("titulo", "Edital de Robótica Aplicada")
                        .param("descricao", "Projeto de robótica educacional.")
                        .param("modalidade", "PIBEX")
                        .param("campus", "CAMP")
                        .param("valorBolsa", "700.00")
                        .param("quantidadeVagas", "4")
                        .param("dataAbertura", "2026-12-01")
                        .param("dataEncerramento", "2026-12-20")
                        .param("linkOficial", "https://uepb.edu.br/edital-050")
                        .param("status", "ABERTO"))
                .andExpect(redirectedUrlPattern("/editais/*?criado"));

        Edital criado = editalRepository.findByNumeroEditalIgnoreCase("050/2026").orElseThrow();
        assertThat(criado.getTitulo()).isEqualTo("Edital de Robótica Aplicada");

        // Edição pelo autor
        mvc.perform(post("/editais/" + criado.getId() + "/editar").with(csrf()).with(user(professor()))
                        .param("numeroEdital", "050/2026")
                        .param("titulo", "Edital de Robótica Aplicada (Atualizado)")
                        .param("descricao", "Descrição revisada.")
                        .param("modalidade", "PIBEX")
                        .param("campus", "CAMP")
                        .param("valorBolsa", "700.00")
                        .param("quantidadeVagas", "6")
                        .param("dataAbertura", "2026-12-01")
                        .param("dataEncerramento", "2026-12-22")
                        .param("linkOficial", "https://uepb.edu.br/edital-050")
                        .param("status", "EM_ANALISE"))
                .andExpect(redirectedUrl("/editais/" + criado.getId() + "?atualizado"));

        assertThat(editalRepository.findById(criado.getId()).orElseThrow().getStatus())
                .isEqualTo(StatusEdital.EM_ANALISE);

        // Exclusão pelo admin
        mvc.perform(post("/editais/" + criado.getId() + "/excluir").with(csrf()).with(user(admin())))
                .andExpect(redirectedUrl("/editais?excluido"));
        assertThat(editalRepository.existsById(criado.getId())).isFalse();
    }

    @Test
    void alunoSalvaERemoveEditalNosFavoritosEVisualizaNoPainel() throws Exception {
        Edital edital = editalRepository.findAllByOrderByDataAberturaDescIdDesc().getFirst();

        mvc.perform(post("/editais/" + edital.getId() + "/favoritar").with(csrf()).with(user(aluno())))
                .andExpect(redirectedUrl("/editais/" + edital.getId() + "?favoritado"));

        mvc.perform(get("/painel").with(user(aluno())))
                .andExpect(status().isOk())
                .andExpect(content().string(containsString(edital.getTitulo())));

        mvc.perform(post("/editais/" + edital.getId() + "/favoritar").with(csrf()).with(user(aluno())))
                .andExpect(redirectedUrl("/editais/" + edital.getId() + "?desfavoritado"));
    }
}
