package com.escuela.dao;

import com.escuela.conexion.ConexionBD;
import com.escuela.modelo.Usuario;
import org.mindrot.jbcrypt.BCrypt;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDAO {

    public Usuario buscarPorUsername(String username) {
        Usuario u = null;
        String sql = "SELECT * FROM usuarios WHERE usuario = ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) u = mapearUsuario(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return u;
    }

    public Usuario validar(String usuario, String clavePlana) {
        Usuario u = buscarPorUsername(usuario);
        if (u == null || !u.isActivo()) return null;
        if (BCrypt.checkpw(clavePlana, u.getClave())) return u;
        return null;
    }

    public boolean crear(Usuario u, String clavePlana) {
        String sql = "INSERT INTO usuarios(usuario, clave, rol, nombres, apellidos, dni, telefono, activo) " +
                     "VALUES(?,?,?,?,?,?,?,1)";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, u.getUsuario());
            ps.setString(2, BCrypt.hashpw(clavePlana, BCrypt.gensalt()));
            ps.setString(3, u.getRol());
            ps.setString(4, u.getNombres());
            ps.setString(5, u.getApellidos());
            ps.setString(6, u.getDni());
            ps.setString(7, u.getTelefono());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error al crear usuario: " + e.getMessage());
            return false;
        }
    }

    public boolean insertarCompleto(Usuario u, String clavePlana) {
        return crear(u, clavePlana);
    }

    public boolean actualizar(Usuario u, String nuevaClave) {
        String sql;
        if (nuevaClave != null && !nuevaClave.trim().isEmpty()) {
            sql = "UPDATE usuarios SET dni=?, nombres=?, apellidos=?, telefono=?, rol=?, usuario=?, clave=? WHERE id=?";
        } else {
            sql = "UPDATE usuarios SET dni=?, nombres=?, apellidos=?, telefono=?, rol=?, usuario=? WHERE id=?";
        }

        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, u.getDni());
            ps.setString(2, u.getNombres());
            ps.setString(3, u.getApellidos());
            ps.setString(4, u.getTelefono());
            ps.setString(5, u.getRol());
            ps.setString(6, u.getUsuario());
            
            if (nuevaClave != null && !nuevaClave.trim().isEmpty()) {
                ps.setString(7, BCrypt.hashpw(nuevaClave, BCrypt.gensalt()));
                ps.setInt(8, u.getId());
            } else {
                ps.setInt(7, u.getId());
            }
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error al actualizar usuario: " + e.getMessage());
            return false;
        }
    }

    // 🚨 MÉTODO ELIMINAR CORREGIDO: Libera llaves foráneas antes de borrar
    public boolean eliminar(int usuarioId) {
        String sqlDesvincularDocente = "UPDATE docentes SET usuario_id = NULL WHERE usuario_id = ?";
        String sqlEliminar = "DELETE FROM usuarios WHERE id = ?";
        
        try (Connection cn = ConexionBD.getConexion()) {
            cn.setAutoCommit(false); // Iniciar transacción

            // 1. Quitar la relación con la tabla docentes (si existe)
            try (PreparedStatement ps1 = cn.prepareStatement(sqlDesvincularDocente)) {
                ps1.setInt(1, usuarioId);
                ps1.executeUpdate();
            }

            // 2. Eliminar el usuario
            try (PreparedStatement ps2 = cn.prepareStatement(sqlEliminar)) {
                ps2.setInt(1, usuarioId);
                int filas = ps2.executeUpdate();
                cn.commit(); // Guardar cambios si todo sale bien
                return filas > 0;
            } catch (SQLException e) {
                cn.rollback(); // Cancelar si falla el borrado
                throw e;
            }
        } catch (SQLException e) {
            System.err.println("Error al eliminar usuario: " + e.getMessage());
            return false;
        }
    }

    public List<Usuario> listarTodos() {
        List<Usuario> lista = new ArrayList<>();
        String sql = "SELECT * FROM usuarios ORDER BY nombres";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) lista.add(mapearUsuario(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    public boolean cambiarEstado(int usuarioId, boolean activo) {
        String sql = "UPDATE usuarios SET activo = ? WHERE id = ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setBoolean(1, activo);
            ps.setInt(2, usuarioId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    private Usuario mapearUsuario(ResultSet rs) throws SQLException {
        Usuario u = new Usuario();
        u.setId(rs.getInt("id"));
        u.setUsuario(rs.getString("usuario"));
        u.setClave(rs.getString("clave"));
        u.setRol(rs.getString("rol"));
        u.setNombres(rs.getString("nombres"));
        u.setApellidos(rs.getString("apellidos"));
        u.setDni(rs.getString("dni"));
        u.setTelefono(rs.getString("telefono"));
        u.setActivo(rs.getBoolean("activo"));
        return u;
    }

    public int buscarIdPorUsuario(String usuario) {
        String sql = "SELECT id FROM usuarios WHERE usuario = ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, usuario);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt("id");
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }
}