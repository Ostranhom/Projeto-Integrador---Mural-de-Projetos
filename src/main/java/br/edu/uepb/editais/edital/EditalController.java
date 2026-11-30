package br.edu.uepb.editais.edital;

import br.edu.uepb.editais.auth.UsuarioLogado;
import jakarta.validation.Valid;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

/**
 * Páginas de editais da UEPB.
 *
 *   GET  /editais                -> lista pública com busca e filtros
 *   GET  /editais/{id}           -> detalhes públicos de um edital
 *   GET  /editais/novo           -> formulário de novo edital (PROFESSOR / ADMIN)
 *   POST /editais/novo           -> salva novo edital
 *   GET  /editais/{id}/editar    -> formulário de edição (autor / ADMIN)
 *   POST /editais/{id}/editar    -> salva edição
 *   POST /editais/{id}/excluir   -> exclui edital (autor / ADMIN)
 *   POST /editais/{id}/favoritar -> salva ou remove dos favoritos (usuário logado)
 */
@Controller
@RequestMapping("/editais")
public class EditalController {

    private final EditalService editalService;

    public EditalController(EditalService editalService) {
        this.editalService = editalService;
    }

    @GetMapping
    public String listar(@RequestParam(required = false) ModalidadeEdital modalidade,
                         @RequestParam(required = false) StatusEdital status,
                         @RequestParam(required = false) String busca,
                         @AuthenticationPrincipal UsuarioLogado usuario,
                         Model model) {
        model.addAttribute("editais", editalService.listar(modalidade, status, busca));
        model.addAttribute("modalidades", ModalidadeEdital.values());
        model.addAttribute("statuses", StatusEdital.values());
        model.addAttribute("modalidadeSelecionada", modalidade);
        model.addAttribute("statusSelecionado", status);
        model.addAttribute("busca", busca == null ? "" : busca.trim());
        model.addAttribute("podePublicar", editalService.podePublicar(usuario));
        return "editais/lista";
    }

    @GetMapping("/{id}")
    public String ver(@PathVariable Long id,
                      @AuthenticationPrincipal UsuarioLogado usuario,
                      Model model) {
        Edital edital = editalService.buscar(id);
        model.addAttribute("edital", edital);
        model.addAttribute("ehFavorito", editalService.ehFavorito(id, usuario));
        model.addAttribute("podeAlterar", editalService.podeAlterar(usuario, edital));
        return "editais/detalhe";
    }

    @GetMapping("/novo")
    public String formularioNovo(@AuthenticationPrincipal UsuarioLogado usuario, Model model) {
        if (!editalService.podePublicar(usuario)) {
            throw new AccessDeniedException("Apenas professores e administradores podem cadastrar editais.");
        }
        model.addAttribute("form", new EditalForm());
        prepararFormulario(model, null);
        return "editais/form";
    }

    @PostMapping("/novo")
    public String criar(@Valid @ModelAttribute("form") EditalForm form,
                        BindingResult resultado,
                        @AuthenticationPrincipal UsuarioLogado usuario,
                        Model model) {
        if (resultado.hasErrors()) {
            prepararFormulario(model, null);
            return "editais/form";
        }
        try {
            Edital edital = editalService.criar(form, usuario);
            return "redirect:/editais/" + edital.getId() + "?criado";
        } catch (EditalException e) {
            resultado.rejectValue(e.getCampo(), "edital", e.getMessage());
            prepararFormulario(model, null);
            return "editais/form";
        }
    }

    @GetMapping("/{id}/editar")
    public String formularioEditar(@PathVariable Long id,
                                   @AuthenticationPrincipal UsuarioLogado usuario,
                                   Model model) {
        Edital edital = editalService.buscar(id);
        if (!editalService.podeAlterar(usuario, edital)) {
            throw new AccessDeniedException("Você não tem permissão para editar este edital.");
        }
        EditalForm form = new EditalForm();
        form.setNumeroEdital(edital.getNumeroEdital());
        form.setTitulo(edital.getTitulo());
        form.setDescricao(edital.getDescricao());
        form.setModalidade(edital.getModalidade());
        form.setCampus(edital.getCampus());
        form.setValorBolsa(edital.getValorBolsa());
        form.setQuantidadeVagas(edital.getQuantidadeVagas());
        form.setDataAbertura(edital.getDataAbertura());
        form.setDataEncerramento(edital.getDataEncerramento());
        form.setLinkOficial(edital.getLinkOficial());
        form.setStatus(edital.getStatus());

        model.addAttribute("form", form);
        prepararFormulario(model, id);
        return "editais/form";
    }

    @PostMapping("/{id}/editar")
    public String editar(@PathVariable Long id,
                         @Valid @ModelAttribute("form") EditalForm form,
                         BindingResult resultado,
                         @AuthenticationPrincipal UsuarioLogado usuario,
                         Model model) {
        if (resultado.hasErrors()) {
            prepararFormulario(model, id);
            return "editais/form";
        }
        try {
            editalService.editar(id, form, usuario);
            return "redirect:/editais/" + id + "?atualizado";
        } catch (EditalException e) {
            resultado.rejectValue(e.getCampo(), "edital", e.getMessage());
            prepararFormulario(model, id);
            return "editais/form";
        }
    }

    @PostMapping("/{id}/excluir")
    public String excluir(@PathVariable Long id, @AuthenticationPrincipal UsuarioLogado usuario) {
        editalService.excluir(id, usuario);
        return "redirect:/editais?excluido";
    }

    @PostMapping("/{id}/favoritar")
    public String favoritar(@PathVariable Long id, @AuthenticationPrincipal UsuarioLogado usuario) {
        boolean salvo = editalService.alternarFavorito(id, usuario);
        return "redirect:/editais/" + id + (salvo ? "?favoritado" : "?desfavoritado");
    }

    private void prepararFormulario(Model model, Long editalId) {
        model.addAttribute("modalidades", ModalidadeEdital.values());
        model.addAttribute("campi", CampusUepb.values());
        model.addAttribute("statuses", StatusEdital.values());
        model.addAttribute("editalId", editalId);
    }
}
