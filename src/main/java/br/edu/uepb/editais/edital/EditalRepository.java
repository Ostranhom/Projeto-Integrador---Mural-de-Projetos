package br.edu.uepb.editais.edital;

import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface EditalRepository extends JpaRepository<Edital, Long> {

    List<Edital> findAllByOrderByDataAberturaDescIdDesc();

    Optional<Edital> findByNumeroEditalIgnoreCase(String numeroEdital);
}
