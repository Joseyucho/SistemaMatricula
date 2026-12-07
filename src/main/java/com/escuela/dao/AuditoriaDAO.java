package com.escuela.dao;

import com.escuela.conexion.ConexionBD;
import com.escuela.modelo.Usuario;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AuditoriaDAO {

    // ========== SESIONES ==========
    public int registrarIngreso(Usuario u, String ip) {
        String sql = "INSERT INTO auditoria_sesiones(usuario_id, usuario_nombre, cargo, ip_origen) VALUES(?,?,?,?)";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, u.getId());
            ps.setString(2, u.getNombres() + " " + u.getApellidos());
            ps.setString(3, u.getRol());
            ps.setString(4, ip);
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public void registrarSalida(int sesionId) {
        String sql = "UPDATE auditoria_sesiones SET fecha_salida = NOW() WHERE id = ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, sesionId);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public List<Object[]> listarSesiones() {
        List<Object[]> lista = new ArrayList<>();
        String sql = "SELECT fecha_ingreso, fecha_salida, usuario_nombre, cargo, ip_origen FROM auditoria_sesiones ORDER BY fecha_ingreso DESC";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(new Object[]{
                    rs.getTimestamp("fecha_ingreso"),
                    rs.getTimestamp("fecha_salida"),
                    rs.getString("usuario_nombre"),
                    rs.getString("cargo"),
                    rs.getString("ip_origen")
                });
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    // ========== MODIFICACIONES DE ALUMNOS ==========
    public void registrarModificacionAlumno(int alumnoId, Usuario u, String motivo, String datosViejos, String datosNuevos, String ip) {
        String sql = "INSERT INTO auditoria_alumnos(alumno_id, usuario_id, usuario_nombre, cargo, motivo, datos_anteriores, datos_nuevos, ip_origen) " +
                     "VALUES(?,?,?,?,?,?,?,?)";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, alumnoId);
            ps.setInt(2, u.getId());
            ps.setString(3, u.getNombres() + " " + u.getApellidos());
            ps.setString(4, u.getRol());
            ps.setString(5, motivo);
            ps.setString(6, datosViejos);
            ps.setString(7, datosNuevos);
            ps.setString(8, ip);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public List<Object[]> listarModificacionesAlumnos() {
        List<Object[]> lista = new ArrayList<>();
        String sql = "SELECT au.fecha_modificacion, au.usuario_nombre, au.cargo, a.apellidos, a.nombres, au.motivo, au.datos_anteriores, au.datos_nuevos, au.ip_origen " +
                     "FROM auditoria_alumnos au INNER JOIN alumnos a ON au.alumno_id = a.id ORDER BY au.fecha_modificacion DESC";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(new Object[]{
                    rs.getTimestamp("fecha_modificacion"),
                    rs.getString("usuario_nombre"),
                    rs.getString("cargo"),
                    rs.getString("apellidos") + ", " + rs.getString("nombres"),
                    rs.getString("motivo"),
                    rs.getString("datos_anteriores"),
                    rs.getString("datos_nuevos"),
                    rs.getString("ip_origen")
                });
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    // ========== MODIFICACIONES DE DOCENTES ==========
    public void registrarModificacionDocente(int docenteId, Usuario u, String motivo, String datosViejos, String datosNuevos, String ip) {
        String sql = "INSERT INTO auditoria_docentes(docente_id, usuario_id, usuario_nombre, cargo, motivo, datos_anteriores, datos_nuevos, ip_origen) " +
                     "VALUES(?,?,?,?,?,?,?,?)";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, docenteId);
            ps.setInt(2, u.getId());
            ps.setString(3, u.getNombres() + " " + u.getApellidos());
            ps.setString(4, u.getRol());
            ps.setString(5, motivo);
            ps.setString(6, datosViejos);
            ps.setString(7, datosNuevos);
            ps.setString(8, ip);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public List<Object[]> listarModificacionesDocentes() {
        List<Object[]> lista = new ArrayList<>();
        String sql = "SELECT au.fecha_modificacion, au.usuario_nombre, au.cargo, d.apellidos, d.nombres, au.motivo, au.datos_anteriores, au.datos_nuevos, au.ip_origen " +
                     "FROM auditoria_docentes au INNER JOIN docentes d ON au.docente_id = d.id ORDER BY au.fecha_modificacion DESC";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(new Object[]{
                    rs.getTimestamp("fecha_modificacion"),
                    rs.getString("usuario_nombre"),
                    rs.getString("cargo"),
                    rs.getString("apellidos") + ", " + rs.getString("nombres"),
                    rs.getString("motivo"),
                    rs.getString("datos_anteriores"),
                    rs.getString("datos_nuevos"),
                    rs.getString("ip_origen")
                });
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    // ========== MODIFICACIONES DE NOTAS ==========
    public List<Object[]> listarAuditoriaNotas() {
        List<Object[]> lista = new ArrayList<>();
        String sql = "SELECT a.fecha_modificacion, a.usuario_nombre, a.cargo, al.apellidos, al.nombres, c.nombre AS curso, a.bimestre, a.nota_anterior, a.nota_nueva, a.motivo " +
                     "FROM auditoria_notas a " +
                     "INNER JOIN alumnos al ON a.alumno_id = al.id " +
                     "INNER JOIN cursos c ON a.curso_id = c.id " +
                     "ORDER BY a.fecha_modificacion DESC";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(new Object[]{
                    rs.getTimestamp("fecha_modificacion"),
                    rs.getString("usuario_nombre"),
                    rs.getString("cargo"),
                    rs.getString("apellidos") + ", " + rs.getString("nombres"),
                    rs.getString("curso"),
                    rs.getInt("bimestre"),
                    rs.getBigDecimal("nota_anterior"),
                    rs.getBigDecimal("nota_nueva"),
                    rs.getString("motivo")
                });
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    // ========== AUDITORÍA DE PAGOS REALIZADOS ==========
    public List<Object[]> listarPagosRealizados() {
        List<Object[]> lista = new ArrayList<>();
        String sql = "SELECT p.fecha_pago, a.apellidos, a.nombres, p.concepto, p.mes, p.anio, p.monto, u.nombres AS usuario " +
                     "FROM pagos p " +
                     "INNER JOIN alumnos a ON p.alumno_id = a.id " +
                     "LEFT JOIN usuarios u ON p.registrado_por = u.id " +
                     "WHERE p.estado = 'PAGADO' " +
                     "ORDER BY p.fecha_pago DESC, p.id DESC";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(new Object[]{
                    rs.getTimestamp("fecha_pago"),
                    rs.getString("apellidos") + ", " + rs.getString("nombres"),
                    rs.getString("concepto"),
                    rs.getInt("mes"),
                    rs.getInt("anio"),
                    rs.getBigDecimal("monto"),
                    rs.getString("usuario") != null ? rs.getString("usuario") : "Sistema"
                });
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    // ========== AUDITORÍA DE PAGOS ANULADOS ==========
    public List<Object[]> listarPagosAnulados() {
        List<Object[]> lista = new ArrayList<>();
        String sql = "SELECT a.apellidos, a.nombres, p.concepto, p.mes, p.anio, p.monto, p.motivo_anulacion " +
                     "FROM pagos p " +
                     "INNER JOIN alumnos a ON p.alumno_id = a.id " +
                     "WHERE p.estado = 'PENDIENTE' AND p.motivo_anulacion IS NOT NULL " +
                     "ORDER BY p.id DESC";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(new Object[]{
                    rs.getString("apellidos") + ", " + rs.getString("nombres"),
                    rs.getString("concepto"),
                    rs.getInt("mes"),
                    rs.getInt("anio"),
                    rs.getBigDecimal("monto"),
                    rs.getString("motivo_anulacion")
                });
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }
    
    public int contarAlertasHoy() {
        int total = 0;
        String sql = "SELECT " +
                     "(SELECT COUNT(*) FROM auditoria_notas WHERE DATE(fecha_modificacion) = CURDATE()) + " +
                     "(SELECT COUNT(*) FROM auditoria_alumnos WHERE DATE(fecha_modificacion) = CURDATE()) + " +
                     "(SELECT COUNT(*) FROM auditoria_docentes WHERE DATE(fecha_modificacion) = CURDATE()) AS total";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) total = rs.getInt("total");
        } catch (SQLException e) { e.printStackTrace(); }
        return total;
    }
}