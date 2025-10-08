package br.com.clinica.service;

import br.com.clinica.model.Paciente;
import br.com.clinica.repository.PacienteRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PacienteService {
    private final PacienteRepository repo;

    public PacienteService(PacienteRepository repo) {
        this.repo = repo;
    }

    public List<Paciente> listar() {
        return repo.findAll();
    }

    public Paciente buscarPorId(Long id) {
        return repo.findById(id).orElse(null);
    }

    public Paciente salvar(Paciente p) {
        return repo.save(p);
    }

    public Paciente atualizar(Long id, Paciente p) {
        p.setId(id);
        return repo.save(p);
    }

    public void deletar(Long id) {
        repo.deleteById(id);
    }
}
