package br.edu.uepb.editais.edital;

import br.edu.uepb.editais.usuario.Usuario;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.PrePersist;
import jakarta.persistence.Table;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * Um edital da UEPB (iniciação científica, extensão, monitoria, estágio ou pós-graduação).
 * Vira a tabela "editais" no banco de dados.
 */
@Entity
@Table(name = "editais")
public class Edital {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "numero_edital", nullable = false, unique = true, length = 20)
    private String numeroEdital;

    @Column(nullable = false, length = 180)
    private String titulo;

    @Column(nullable = false, length = 4000)
    private String descricao;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 30)
    private ModalidadeEdital modalidade;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 10)
    private CampusUepb campus;

    @Column(name = "valor_bolsa", nullable = false, precision = 10, scale = 2)
    private BigDecimal valorBolsa;

    @Column(name = "quantidade_vagas", nullable = false)
    private int quantidadeVagas;

    @Column(name = "data_abertura", nullable = false)
    private LocalDate dataAbertura;

    @Column(name = "data_encerramento", nullable = false)
    private LocalDate dataEncerramento;

    @Column(name = "link_oficial", nullable = false, length = 300)
    private String linkOficial;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private StatusEdital status;

    @ManyToOne(optional = false)
    @JoinColumn(name = "publicado_por_id")
    private Usuario publicadoPor;

    @Column(name = "criado_em", nullable = false, updatable = false)
    private LocalDateTime criadoEm;

    protected Edital() {
        // construtor vazio exigido pelo JPA
    }

    public Edital(String numeroEdital,
                  String titulo,
                  String descricao,
                  ModalidadeEdital modalidade,
                  CampusUepb campus,
                  BigDecimal valorBolsa,
                  int quantidadeVagas,
                  LocalDate dataAbertura,
                  LocalDate dataEncerramento,
                  String linkOficial,
                  StatusEdital status,
                  Usuario publicadoPor) {
        this.numeroEdital = numeroEdital;
        this.titulo = titulo;
        this.descricao = descricao;
        this.modalidade = modalidade;
        this.campus = campus;
        this.valorBolsa = valorBolsa;
        this.quantidadeVagas = quantidadeVagas;
        this.dataAbertura = dataAbertura;
        this.dataEncerramento = dataEncerramento;
        this.linkOficial = linkOficial;
        this.status = status;
        this.publicadoPor = publicadoPor;
    }

    @PrePersist
    void aoCriar() {
        this.criadoEm = LocalDateTime.now();
    }

    public void atualizar(String numeroEdital,
                          String titulo,
                          String descricao,
                          ModalidadeEdital modalidade,
                          CampusUepb campus,
                          BigDecimal valorBolsa,
                          int quantidadeVagas,
                          LocalDate dataAbertura,
                          LocalDate dataEncerramento,
                          String linkOficial,
                          StatusEdital status) {
        this.numeroEdital = numeroEdital;
        this.titulo = titulo;
        this.descricao = descricao;
        this.modalidade = modalidade;
        this.campus = campus;
        this.valorBolsa = valorBolsa;
        this.quantidadeVagas = quantidadeVagas;
        this.dataAbertura = dataAbertura;
        this.dataEncerramento = dataEncerramento;
        this.linkOficial = linkOficial;
        this.status = status;
    }

    public boolean isVoluntario() {
        return valorBolsa == null || valorBolsa.compareTo(BigDecimal.ZERO) == 0;
    }

    public Long getId() {
        return id;
    }

    public String getNumeroEdital() {
        return numeroEdital;
    }

    public String getTitulo() {
        return titulo;
    }

    public String getDescricao() {
        return descricao;
    }

    public ModalidadeEdital getModalidade() {
        return modalidade;
    }

    public CampusUepb getCampus() {
        return campus;
    }

    public BigDecimal getValorBolsa() {
        return valorBolsa;
    }

    public int getQuantidadeVagas() {
        return quantidadeVagas;
    }

    public LocalDate getDataAbertura() {
        return dataAbertura;
    }

    public LocalDate getDataEncerramento() {
        return dataEncerramento;
    }

    public String getLinkOficial() {
        return linkOficial;
    }

    public StatusEdital getStatus() {
        return status;
    }

    public Usuario getPublicadoPor() {
        return publicadoPor;
    }

    public LocalDateTime getCriadoEm() {
        return criadoEm;
    }
}
