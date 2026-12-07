package com.escuela.dao;

import com.escuela.conexion.ConexionBD;
import com.escuela.modelo.Docente;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class DocenteDAO {

    public boolean insertar(Docente d) {
        String sql = "INSERT INTO docentes(dni, nombres, apellidos, especialidad, telefono, email, estado, usuario_id) " +
                     "VALUES(?, ?, ?, ?, ?, ?, 'ACTIVO', ?)";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, d.getDni());
            ps.setString(2, d.getNombres());
            ps.setString(3, d.getApellidos());
            ps.setString(4, d.getEspecialidad());
            ps.setString(5, d.getTelefono());
            ps.setString(6, d.getEmail());
            ps.setInt(7, d.getUsuarioId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean actualizar(Docente d) {
        String sql = "UPDATE docentes SET dni=?, nombres=?, apellidos=?, especialidad=?, telefono=?, email=? WHERE id=?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, d.getDni());
            ps.setString(2, d.getNombres());
            ps.setString(3, d.getApellidos());
            ps.setString(4, d.getEspecialidad());
            ps.setString(5, d.getTelefono());
            ps.setString(6, d.getEmail());
            ps.setInt(7, d.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean cambiarEstado(int docenteId, String nuevoEstado) {
        String sql = "UPDATE docentes SET estado = ? WHERE id = ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, nuevoEstado);
            ps.setInt(2, docenteId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    // 🚨 ELIMINACIÓN LÓGICA: Cambia estado a 'ELIMINADO' y desactiva el usuario
    public boolean eliminarLogico(int docenteId) {
        String sqlUpdateDocente = "UPDATE docentes SET estado = 'ELIMINADO' WHERE id = ?";
        String sqlUpdateUsuario = "UPDATE usuarios SET activo = 0 WHERE id = (SELECT usuario_id FROM docentes WHERE id = ?)";
        
        try (Connection cn = ConexionBD.getConexion()) {
            cn.setAutoCommit(false);
            
            // 1. Cambiar estado del docente
            try (PreparedStatement ps = cn.prepareStatement(sqlUpdateDocente)) {
                ps.setInt(1, docenteId);
                ps.executeUpdate();
            }
            
            // 2. Desactivar el usuario para que no pueda iniciar sesión
            try (PreparedStatement ps = cn.prepareStatement(sqlUpdateUsuario)) {
                ps.setInt(1, docenteId);
                ps.executeUpdate();
            }
            
            cn.commit();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Docente buscarPorId(int id) {
        Docente d = null;
        String sql = "SELECT * FROM docentes WHERE id = ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    d = new Docente();
                    d.setId(rs.getInt("id"));
                    d.setDni(rs.getString("dni"));
                    d.setNombres(rs.getString("nombres"));
                    d.setApellidos(rs.getString("apellidos"));
                    d.setEspecialidad(rs.getString("especialidad"));
                    d.setTelefono(rs.getString("telefono"));
                    d.setEmail(rs.getString("email"));
                    d.setEstado(rs.getString("estado"));
                    d.setUsuarioId(rs.getInt("usuario_id"));
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return d;
    }

    public int buscarIdPorUsuario(int usuarioId) {
        String sql = "SELECT id FROM docentes WHERE usuario_id = ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, usuarioId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt("id");
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public List<Docente> listarTodos() {
        List<Docente> lista = new ArrayList<>();
        // 🚨 SOLO MOSTRAR LOS QUE NO ESTÁN ELIMINADOS
        String sql = "SELECT * FROM docentes WHERE estado != 'ELIMINADO' ORDER BY apellidos";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Docente d = new Docente();
                d.setId(rs.getInt("id"));
                d.setDni(rs.getString("dni"));
                d.setNombres(rs.getString("nombres"));
                d.setApellidos(rs.getString("apellidos"));
                d.setEspecialidad(rs.getString("especialidad"));
                d.setTelefono(rs.getString("telefono"));
                d.setEmail(rs.getString("email"));
                d.setEstado(rs.getString("estado"));
                d.setUsuarioId(rs.getInt("usuario_id"));
                lista.add(d);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }
}