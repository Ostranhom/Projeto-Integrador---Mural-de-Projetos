package br.edu.uepb.editais.edital;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import org.springframework.format.annotation.DateTimeFormat;

import java.math.BigDecimal;
import java.time.LocalDate;

/** Dados do formulário de cadastro/edição de edital. */
public class EditalForm {

    @NotBlank(message = "Informe o número do edital (por exemplo: 001/2026).")
    @Size(max = 20, message = "O número do edital pode ter no máximo 20 caracteres.")
    private String numeroEdital;

    @NotBlank(message = "Informe um título claro para o edital.")
    @Size(max = 180, message = "O título pode ter no máximo 180 caracteres.")
    private String titulo;

    @NotBlank(message = "Descreva o objetivo, os requisitos e como participar do edital.")
    @Size(max = 4000, message = "A descrição pode ter no máximo 4000 caracteres.")
    private String descricao;

    @NotNull(message = "Escolha a modalidade do edital.")
    private ModalidadeEdital modalidade;

    @NotNull(message = "Escolha o campus principal do edital.")
    private CampusUepb campus = CampusUepb.CAMP;

    @NotNull(message = "Informe o valor da bolsa (use 0 para edital voluntário).")
    @DecimalMin(value = "0.00", message = "O valor da bolsa não pode ser negativo.")
    private BigDecimal valorBolsa = BigDecimal.ZERO;

    @NotNull(message = "Informe a quantidade de vagas.")
    @Min(value = 0, message = "A quantidade de vagas não pode ser negativa.")
    private Integer quantidadeVagas = 1;

    @NotNull(message = "Informe a data de abertura das inscrições.")
    @DateTimeFormat(iso = DateTimeFormat.ISO.DATE)
    private LocalDate dataAbertura;

    @NotNull(message = "Informe a data de encerramento das inscrições.")
    @DateTimeFormat(iso = DateTimeFormat.ISO.DATE)
    private LocalDate dataEncerramento;

    @NotBlank(message = "Informe o link oficial do edital na UEPB.")
    @Size(max = 300, message = "O link oficial pode ter no máximo 300 caracteres.")
    @Pattern(regexp = "^https?://.+", message = "Digite um endereço completo começando com https:// ou http://.")
    private String linkOficial;

    @NotNull(message = "Escolha a situação atual do edital.")
    private StatusEdital status = StatusEdital.ABERTO;

    public String getNumeroEdital() {
        return numeroEdital;
    }

    public void setNumeroEdital(String numeroEdital) {
        this.numeroEdital = numeroEdital == null ? null : numeroEdital.trim();
    }

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo == null ? null : titulo.trim();
    }

    public String getDescricao() {
        return descricao;
    }

    public void setDescricao(String descricao) {
        this.descricao = descricao == null ? null : descricao.trim();
    }

    public ModalidadeEdital getModalidade() {
        return modalidade;
    }

    public void setModalidade(ModalidadeEdital modalidade) {
        this.modalidade = modalidade;
    }

    public CampusUepb getCampus() {
        return campus;
    }

    public void setCampus(CampusUepb campus) {
        this.campus = campus;
    }

    public BigDecimal getValorBolsa() {
        return valorBolsa;
    }

    public void setValorBolsa(BigDecimal valorBolsa) {
        this.valorBolsa = valorBolsa;
    }

    public Integer getQuantidadeVagas() {
        return quantidadeVagas;
    }

    public void setQuantidadeVagas(Integer quantidadeVagas) {
        this.quantidadeVagas = quantidadeVagas;
    }

    public LocalDate getDataAbertura() {
        return dataAbertura;
    }

    public void setDataAbertura(LocalDate dataAbertura) {
        this.dataAbertura = dataAbertura;
    }

    public LocalDate getDataEncerramento() {
        return dataEncerramento;
    }

    public void setDataEncerramento(LocalDate dataEncerramento) {
        this.dataEncerramento = dataEncerramento;
    }

    public String getLinkOficial() {
        return linkOficial;
    }

    public void setLinkOficial(String linkOficial) {
        this.linkOficial = linkOficial == null ? null : linkOficial.trim();
    }

    public StatusEdital getStatus() {
        return status;
    }

    public void setStatus(StatusEdital status) {
        this.status = status;
    }
}
