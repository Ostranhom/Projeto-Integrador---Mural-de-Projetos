package br.edu.uepb.editais.edital;

/** Campi da UEPB (sigla de 4 letras compatível com o script SQL). */
public enum CampusUepb {

    CAMP("Campina Grande (Campus I)"),
    LAGO("Lagoa Seca (Campus II)"),
    GUAR("Guarabira (Campus III)"),
    CATU("Catolé do Rocha (Campus IV)"),
    JPES("João Pessoa (Campus V)"),
    MONS("Monteiro (Campus VI)"),
    PATU("Patos (Campus VII)"),
    ARAR("Araruna (Campus VIII)");

    private final String descricao;

    CampusUepb(String descricao) {
        this.descricao = descricao;
    }

    public String getDescricao() {
        return descricao;
    }
}
