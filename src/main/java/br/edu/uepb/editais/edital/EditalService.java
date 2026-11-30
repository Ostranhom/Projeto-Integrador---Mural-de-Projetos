package br.edu.uepb.editais.edital;

import br.edu.uepb.editais.auth.UsuarioLogado;
import br.edu.uepb.editais.usuario.Perfil;
import br.edu.uepb.editais.usuario.Usuario;
import br.edu.uepb.editais.usuario.UsuarioRepository;
import org.springframework.http.HttpStatus;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Optional;

/** Regras de negócio para editais e favoritos. */
@Service
public class EditalService {

    private final EditalRepository editalRepository;
    private final EditalFavoritoRepository favoritoRepository;
    private final UsuarioRepository usuarioRepository;

    public EditalService(EditalRepository editalRepository,
                         EditalFavoritoRepository favoritoRepository,
                         UsuarioRepository usuarioRepository) {
        this.editalRepository = editalRepository;
        this.favoritoRepository = favoritoRepository;
        this.usuarioRepository = usuarioRepository;
    }

    public List<Edital> listar(ModalidadeEdital modalidade, StatusEdital status, String busca) {
        List<Edital> todos = editalRepository.findAllByOrderByDataAberturaDescIdDesc();
        String termo = busca == null ? "" : busca.trim().toLowerCase(Locale.ROOT);

        List<Edital> filtrados = new ArrayList<>();
        for (Edital edital : todos) {
            if (modalidade != null && edital.getModalidade() != modalidade) {
                continue;
            }
            if (status != null && edital.getStatus() != status) {
                continue;
            }
            if (!termo.isEmpty() && !correspondeBusca(edital, termo)) {
                continue;
            }
            filtrados.add(edital);
        }
        return filtrados;
    }

    public List<Edital> listarRecentes(int limite) {
        List<Edital> todos = editalRepository.findAllByOrderByDataAberturaDescIdDesc();
        return todos.size() <= limite ? todos : todos.subList(0, limite);
    }

    public Edital buscar(Long id) {
        return editalRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Edital não encontrado."));
    }

    public boolean podePublicar(UsuarioLogado usuario) {
        if (usuario == null) {
            return false;
        }
        return usuario.getPerfil() == Perfil.PROFESSOR || usuario.getPerfil() == Perfil.ADMIN;
    }

    public boolean podeAlterar(UsuarioLogado usuario, Edital edital) {
        if (usuario == null) {
            return false;
        }
        return usuario.getId().equals(edital.getPublicadoPor().getId())
                || usuario.getPerfil() == Perfil.ADMIN;
    }

    @Transactional
    public Edital criar(EditalForm form, UsuarioLogado usuario) {
        if (!podePublicar(usuario)) {
            throw new AccessDeniedException("Apenas professores e administradores podem cadastrar editais.");
        }
        validarRegras(form, null);

        Usuario autor = usuarioRepository.getReferenceById(usuario.getId());
        Edital edital = new Edital(
                form.getNumeroEdital(),
                form.getTitulo(),
                form.getDescricao(),
                form.getModalidade(),
                form.getCampus(),
                form.getValorBolsa(),
                form.getQuantidadeVagas(),
                form.getDataAbertura(),
                form.getDataEncerramento(),
                form.getLinkOficial(),
                form.getStatus(),
                autor);
        return editalRepository.save(edital);
    }

    @Transactional
    public void editar(Long id, EditalForm form, UsuarioLogado usuario) {
        Edital edital = buscar(id);
        if (!podeAlterar(usuario, edital)) {
            throw new AccessDeniedException("Você não tem permissão para editar este edital.");
        }
        validarRegras(form, id);

        edital.atualizar(
                form.getNumeroEdital(),
                form.getTitulo(),
                form.getDescricao(),
                form.getModalidade(),
                form.getCampus(),
                form.getValorBolsa(),
                form.getQuantidadeVagas(),
                form.getDataAbertura(),
                form.getDataEncerramento(),
                form.getLinkOficial(),
                form.getStatus());
        editalRepository.save(edital);
    }

    @Transactional
    public void excluir(Long id, UsuarioLogado usuario) {
        Edital edital = buscar(id);
        if (!podeAlterar(usuario, edital)) {
            throw new AccessDeniedException("Você não tem permissão para excluir este edital.");
        }
        favoritoRepository.deleteByEditalId(id);
        editalRepository.delete(edital);
    }

    public boolean ehFavorito(Long editalId, UsuarioLogado usuario) {
        if (usuario == null) {
            return false;
        }
        return favoritoRepository.existsByUsuarioIdAndEditalId(usuario.getId(), editalId);
    }

    /** Salva ou remove o edital dos favoritos do usuário. Retorna true se ficou salvo. */
    @Transactional
    public boolean alternarFavorito(Long editalId, UsuarioLogado usuario) {
        Edital edital = buscar(editalId);
        if (favoritoRepository.existsByUsuarioIdAndEditalId(usuario.getId(), editalId)) {
            favoritoRepository.deleteByUsuarioIdAndEditalId(usuario.getId(), editalId);
            return false;
        }
        Usuario dono = usuarioRepository.getReferenceById(usuario.getId());
        favoritoRepository.save(new EditalFavorito(dono, edital));
        return true;
    }

    public List<Edital> listarFavoritos(UsuarioLogado usuario) {
        List<EditalFavorito> favoritos = favoritoRepository.findByUsuarioIdOrderBySalvoEmDesc(usuario.getId());
        List<Edital> editais = new ArrayList<>();
        for (EditalFavorito favorito : favoritos) {
            editais.add(favorito.getEdital());
        }
        return editais;
    }

    private void validarRegras(EditalForm form, Long idAtual) {
        if (form.getDataEncerramento().isBefore(form.getDataAbertura())) {
            throw new EditalException("dataEncerramento",
                    "A data de encerramento precisa ser igual ou posterior à data de abertura.");
        }
        Optional<Edital> existente = editalRepository.findByNumeroEditalIgnoreCase(form.getNumeroEdital());
        if (existente.isPresent() && !existente.get().getId().equals(idAtual)) {
            throw new EditalException("numeroEdital",
                    "Já existe um edital cadastrado com o número " + form.getNumeroEdital() + ".");
        }
    }

    private static boolean correspondeBusca(Edital edital, String termo) {
        return edital.getTitulo().toLowerCase(Locale.ROOT).contains(termo)
                || edital.getNumeroEdital().toLowerCase(Locale.ROOT).contains(termo)
                || edital.getDescricao().toLowerCase(Locale.ROOT).contains(termo)
                || edital.getCampus().getDescricao().toLowerCase(Locale.ROOT).contains(termo);
    }
}
