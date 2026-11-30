/**
 * Melhorias progressivas do FIP:
 * 1. Menu mobile acessível (abre/fecha por clique, Enter, Espaço e Escape).
 * 2. Estados de carregamento ao enviar formulários (evita clique duplo e anuncia status).
 * 3. Foco automático no resumo de erro quando o formulário retorna inválido.
 * 4. Contador de caracteres em campos de texto longos.
 */
(function () {
    "use strict";

    function iniciarMenuMobile() {
        var botao = document.querySelector(".menu-toggle");
        var menu = document.getElementById("menu-principal");
        if (!botao || !menu) {
            return;
        }

        function definirAberto(aberto) {
            menu.classList.toggle("aberto", aberto);
            botao.setAttribute("aria-expanded", String(aberto));
            botao.setAttribute("aria-label", aberto ? "Fechar menu de navegação" : "Abrir menu de navegação");
        }

        botao.addEventListener("click", function () {
            var estaAberto = botao.getAttribute("aria-expanded") === "true";
            definirAberto(!estaAberto);
        });

        document.addEventListener("keydown", function (evento) {
            if (evento.key === "Escape" && botao.getAttribute("aria-expanded") === "true") {
                definirAberto(false);
                botao.focus();
            }
        });

        window.addEventListener("resize", function () {
            if (window.innerWidth > 720 && botao.getAttribute("aria-expanded") === "true") {
                definirAberto(false);
            }
        });
    }

    function iniciarEstadosDeCarregamento() {
        var statusGlobal = document.getElementById("status-global");
        var formularios = document.querySelectorAll("form");

        formularios.forEach(function (form) {
            form.addEventListener("submit", function (evento) {
                if (evento.defaultPrevented) {
                    return;
                }
                if (form.dataset.enviando === "true") {
                    evento.preventDefault();
                    return;
                }

                var botao = evento.submitter || form.querySelector('button[type="submit"], input[type="submit"]');
                if (!botao) {
                    return;
                }

                form.dataset.enviando = "true";
                form.setAttribute("aria-busy", "true");

                var textoCarregando = botao.getAttribute("data-loading") || "Carregando...";
                if (!botao.dataset.textoOriginal) {
                    botao.dataset.textoOriginal = botao.textContent.trim();
                }

                botao.disabled = true;
                botao.classList.add("carregando");
                botao.innerHTML = '<span class="spinner" aria-hidden="true"></span> ' + textoCarregando;

                if (statusGlobal) {
                    statusGlobal.textContent = textoCarregando;
                }
            });
        });

        // Se o usuário voltar usando o botão Voltar do navegador (bfcache), restaura os botões
        window.addEventListener("pageshow", function () {
            document.querySelectorAll('form[data-enviando="true"]').forEach(function (form) {
                delete form.dataset.enviando;
                form.removeAttribute("aria-busy");
                form.querySelectorAll("button.carregando").forEach(function (botao) {
                    botao.disabled = false;
                    botao.classList.remove("carregando");
                    if (botao.dataset.textoOriginal) {
                        botao.textContent = botao.dataset.textoOriginal;
                    }
                });
            });
        });
    }

    function focarErroSeExistir() {
        var alertaErro = document.querySelector('main .alerta-erro[tabindex="-1"]');
        if (alertaErro) {
            alertaErro.focus();
        }
    }

    function iniciarContadores() {
        document.querySelectorAll("textarea[data-contador]").forEach(function (campo) {
            var maximo = parseInt(campo.getAttribute("data-contador"), 10);
            if (!maximo) {
                return;
            }
            var contador = document.createElement("p");
            contador.className = "contador-caracteres";
            contador.setAttribute("aria-live", "polite");

            function atualizar() {
                var atual = campo.value.length;
                contador.textContent = atual + " de " + maximo + " caracteres";
                contador.classList.toggle("contador-alerta", atual >= maximo * 0.9);
            }

            campo.insertAdjacentElement("afterend", contador);
            campo.addEventListener("input", atualizar);
            atualizar();
        });
    }

    document.addEventListener("DOMContentLoaded", function () {
        iniciarMenuMobile();
        iniciarEstadosDeCarregamento();
        focarErroSeExistir();
        iniciarContadores();
    });
})();
