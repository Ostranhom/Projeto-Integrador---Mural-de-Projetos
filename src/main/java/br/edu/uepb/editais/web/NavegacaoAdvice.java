package br.edu.uepb.editais.web;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

/** Disponibiliza o caminho atual para destacar o item ativo no menu (aria-current="page"). */
@ControllerAdvice
public class NavegacaoAdvice {

    @ModelAttribute("uriAtual")
    public String uriAtual(HttpServletRequest request) {
        return request == null ? "" : request.getRequestURI();
    }
}
