package com.escuela.facade;

import com.escuela.dao.*;
import com.escuela.modelo.*;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.List;

public class MatriculaFacade {

    private final AlumnoDAO alumnoDAO = new AlumnoDAO();
    private final DocenteDAO docenteDAO = new DocenteDAO();
    private final CursoDAO cursoDAO = new CursoDAO();
    private final PagoDAO pagoDAO = new PagoDAO();
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    public boolean matricularAlumno(Alumno alumno) throws SQLException {
        if (!alumnoDAO.insertar(alumno)) {
            return false;
        }
        int anio = java.time.LocalDate.now().getYear();
        pagoDAO.generarMensualidades(alumno.getId(), anio, new BigDecimal("250.00"));
        return true;
    }

    public boolean registrarDocente(Docente d, String username, String password) {
        return registrarDocenteConUsuario(d, username, password);
    }

    public boolean registrarDocenteConUsuario(Docente d, String username, String password) {
        Usuario u = new Usuario();
        u.setUsuario(username);
        u.setRol("DOCENTE");
        u.setNombres(d.getNombres());
        u.setApellidos(d.getApellidos());
        u.setDni(d.getDni());
        u.setTelefono(d.getTelefono());
        
        // 🚨 Ahora sí llama al método que existe en el DAO
        if (!usuarioDAO.crear(u, password)) {
            return false;
        }
        
        int usuarioId = usuarioDAO.buscarIdPorUsuario(username);
        if (usuarioId == 0) return false;
        
        d.setUsuarioId(usuarioId);
        return docenteDAO.insertar(d);
    }

    public boolean registrarCurso(Curso c) {
        return cursoDAO.insertar(c);
    }

    public int mesesAdeudados(int alumnoId) {
        return pagoDAO.contarMensualidadesImpagas(alumnoId);
    }

    public Alumno buscarAlumno(int id) {
        return alumnoDAO.buscarPorId(id);
    }
    
    public List<Alumno> listarAlumnos() { return alumnoDAO.listarTodos(); }
    public List<Docente> listarDocentes() { return docenteDAO.listarTodos(); }
    public List<Curso> listarCursos() { return cursoDAO.listarTodos(); }
}