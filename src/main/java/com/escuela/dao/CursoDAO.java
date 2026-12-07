package com.escuela.dao;

import com.escuela.conexion.ConexionBD;
import com.escuela.modelo.Curso;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CursoDAO {

    public boolean insertar(Curso c) {
        String sql = "INSERT INTO cursos(nombre, nivel, grado, seccion, docente_id, hora_inicio, hora_fin, dia_semana) " +
                     "VALUES(?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, c.getNombre());
            ps.setString(2, c.getNivel());
            ps.setInt(3, c.getGrado());
            ps.setString(4, c.getSeccion());
            ps.setInt(5, c.getDocenteId());
            ps.setString(6, c.getHoraInicio());
            ps.setString(7, c.getHoraFin());
            ps.setString(8, c.getDiaSemana());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean actualizar(Curso c) {
        String sql = "UPDATE cursos SET nombre=?, nivel=?, grado=?, seccion=?, docente_id=?, hora_inicio=?, hora_fin=?, dia_semana=? WHERE id=?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, c.getNombre());
            ps.setString(2, c.getNivel());
            ps.setInt(3, c.getGrado());
            ps.setString(4, c.getSeccion());
            ps.setInt(5, c.getDocenteId());
            ps.setString(6, c.getHoraInicio());
            ps.setString(7, c.getHoraFin());
            ps.setString(8, c.getDiaSemana());
            ps.setInt(9, c.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    // Obtener cursos asignados a un docente específico
    public List<Curso> listarPorDocente(int docenteId) {
        List<Curso> lista = new ArrayList<>();
        String sql = "SELECT * FROM cursos WHERE docente_id = ? ORDER BY nombre";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, docenteId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Curso c = new Curso();
                    c.setId(rs.getInt("id"));
                    c.setNombre(rs.getString("nombre"));
                    c.setNivel(rs.getString("nivel"));
                    c.setGrado(rs.getInt("grado"));
                    c.setSeccion(rs.getString("seccion"));
                    c.setDocenteId(rs.getInt("docente_id"));
                    lista.add(c);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    // Obtener el primer curso del docente (para autocompletar filtros)
    public Curso obtenerPrimerCursoDocente(int docenteId) {
        Curso c = null;
        String sql = "SELECT * FROM cursos WHERE docente_id = ? LIMIT 1";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, docenteId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    c = new Curso();
                    c.setId(rs.getInt("id"));
                    c.setNombre(rs.getString("nombre"));
                    c.setNivel(rs.getString("nivel"));
                    c.setGrado(rs.getInt("grado"));
                    c.setSeccion(rs.getString("seccion"));
                    c.setDocenteId(rs.getInt("docente_id"));
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return c;
    }

    public List<Curso> listarTodos() {
        List<Curso> lista = new ArrayList<>();
        String sql = "SELECT * FROM cursos ORDER BY nivel, grado, nombre";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Curso c = new Curso();
                c.setId(rs.getInt("id"));
                c.setNombre(rs.getString("nombre"));
                c.setNivel(rs.getString("nivel"));
                c.setGrado(rs.getInt("grado"));
                c.setSeccion(rs.getString("seccion"));
                c.setDocenteId(rs.getInt("docente_id"));
                c.setHoraInicio(rs.getString("hora_inicio"));
                c.setHoraFin(rs.getString("hora_fin"));
                c.setDiaSemana(rs.getString("dia_semana"));
                lista.add(c);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    public List<Curso> listarPorNivelGrado(String nivel, int grado) {
        List<Curso> lista = new ArrayList<>();
        String sql = "SELECT * FROM cursos WHERE nivel = ? AND grado = ? ORDER BY nombre";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, nivel);
            ps.setInt(2, grado);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Curso c = new Curso();
                    c.setId(rs.getInt("id"));
                    c.setNombre(rs.getString("nombre"));
                    c.setNivel(rs.getString("nivel"));
                    c.setGrado(rs.getInt("grado"));
                    c.setSeccion(rs.getString("seccion"));
                    c.setDocenteId(rs.getInt("docente_id"));
                    lista.add(c);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    public Curso buscarPorId(int id) {
        Curso c = null;
        String sql = "SELECT * FROM cursos WHERE id = ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    c = new Curso();
                    c.setId(rs.getInt("id"));
                    c.setNombre(rs.getString("nombre"));
                    c.setNivel(rs.getString("nivel"));
                    c.setGrado(rs.getInt("grado"));
                    c.setSeccion(rs.getString("seccion"));
                    c.setDocenteId(rs.getInt("docente_id"));
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return c;
    }
}