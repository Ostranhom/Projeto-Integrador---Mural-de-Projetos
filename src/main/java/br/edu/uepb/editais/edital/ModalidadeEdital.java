package br.edu.uepb.editais.edital;

/** Modalidades de editais acadêmicos divulgados na UEPB. */
public enum ModalidadeEdital {

    PIBIC("Iniciação Científica (PIBIC)"),
    PIBEX("Extensão (PIBEX)"),
    MONITORIA("Monitoria"),
    ESTAGIO("Estágio"),
    POS_GRADUACAO("Pós-graduação");

    private final String descricao;

    ModalidadeEdital(String descricao) {
        this.descricao = descricao;
    }

    public String getDescricao() {
        return descricao;
    }
}
