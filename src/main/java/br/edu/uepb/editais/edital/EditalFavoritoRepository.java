package br.edu.uepb.editais.edital;

import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface EditalFavoritoRepository extends JpaRepository<EditalFavorito, Long> {

    boolean existsByUsuarioIdAndEditalId(Long usuarioId, Long editalId);

    void deleteByUsuarioIdAndEditalId(Long usuarioId, Long editalId);

    void deleteByEditalId(Long editalId);

    List<EditalFavorito> findByUsuarioIdOrderBySalvoEmDesc(Long usuarioId);
}
