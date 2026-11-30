package br.edu.uepb.editais.edital;

import br.edu.uepb.editais.usuario.Usuario;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.PrePersist;
import jakarta.persistence.Table;
import jakarta.persistence.UniqueConstraint;

import java.time.LocalDateTime;

/** Guarda quais editais cada usuário salvou nos favoritos. */
@Entity
@Table(
        name = "editais_favoritos",
        uniqueConstraints = @UniqueConstraint(columnNames = {"usuario_id", "edital_id"})
)
public class EditalFavorito {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(optional = false)
    @JoinColumn(name = "usuario_id")
    private Usuario usuario;

    @ManyToOne(optional = false)
    @JoinColumn(name = "edital_id")
    private Edital edital;

    @Column(name = "salvo_em", nullable = false, updatable = false)
    private LocalDateTime salvoEm;

    protected EditalFavorito() {
        // construtor vazio exigido pelo JPA
    }

    public EditalFavorito(Usuario usuario, Edital edital) {
        this.usuario = usuario;
        this.edital = edital;
    }

    @PrePersist
    void aoSalvar() {
        this.salvoEm = LocalDateTime.now();
    }

    public Long getId() {
        return id;
    }

    public Usuario getUsuario() {
        return usuario;
    }

    public Edital getEdital() {
        return edital;
    }

    public LocalDateTime getSalvoEm() {
        return salvoEm;
    }
}
