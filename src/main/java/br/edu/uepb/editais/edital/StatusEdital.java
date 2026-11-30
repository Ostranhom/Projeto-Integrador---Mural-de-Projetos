package br.edu.uepb.editais.edital;

/** Situação atual de um edital. */
public enum StatusEdital {

    ABERTO("Aberto"),
    EM_ANALISE("Em análise"),
    RESULTADO("Resultado divulgado"),
    ENCERRADO("Encerrado"),
    CANCELADO("Cancelado");

    private final String descricao;

    StatusEdital(String descricao) {
        this.descricao = descricao;
    }

    public String getDescricao() {
        return descricao;
    }
}
