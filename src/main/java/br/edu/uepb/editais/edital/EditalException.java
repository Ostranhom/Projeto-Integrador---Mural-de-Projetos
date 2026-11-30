package br.edu.uepb.editais.edital;

/** Erro de regra de negócio associado a um campo específico do formulário de edital. */
public class EditalException extends RuntimeException {

    private final String campo;

    public EditalException(String campo, String mensagem) {
        super(mensagem);
        this.campo = campo;
    }

    public String getCampo() {
        return campo;
    }
}
