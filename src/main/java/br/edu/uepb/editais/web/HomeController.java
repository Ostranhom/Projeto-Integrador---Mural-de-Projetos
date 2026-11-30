package br.edu.uepb.editais.web;

import br.edu.uepb.editais.auth.UsuarioLogado;
import br.edu.uepb.editais.edital.EditalService;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    private final EditalService editalService;

    public HomeController(EditalService editalService) {
        this.editalService = editalService;
    }

    /** Página inicial pública com os editais mais recentes. */
    @GetMapping("/")
    public String index(Model model) {
        model.addAttribute("editaisRecentes", editalService.listarRecentes(6));
        return "index";
    }

    /** Área logada: ponto de partida para alunos e professores, incluindo editais salvos. */
    @GetMapping("/painel")
    public String painel(@AuthenticationPrincipal UsuarioLogado usuario, Model model) {
        model.addAttribute("usuario", usuario);
        model.addAttribute("editaisFavoritos", editalService.listarFavoritos(usuario));
        return "painel";
    }
}
