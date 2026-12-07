package com.escuela.dao;

import com.escuela.conexion.ConexionBD;
import com.escuela.modelo.Nota;
import com.escuela.modelo.Usuario;
import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class NotaDAO {

    public int existeNota(int alumnoId, int cursoId, int bimestre) {
        String sql = "SELECT id FROM notas WHERE alumno_id = ? AND curso_id = ? AND bimestre = ? AND anio = YEAR(CURDATE())";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, alumnoId);
            ps.setInt(2, cursoId);
            ps.setInt(3, bimestre);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt("id");
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public boolean insertar(Nota n) {
        String sql = "INSERT INTO notas(alumno_id, curso_id, bimestre, nota, anio) VALUES(?, ?, ?, ?, YEAR(CURDATE()))";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, n.getAlumnoId());
            ps.setInt(2, n.getCursoId());
            ps.setInt(3, n.getBimestre());
            ps.setBigDecimal(4, n.getNota());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { 
            e.printStackTrace(); 
            return false; 
        }
    }

    public BigDecimal obtenerNotaActual(int notaId) {
        String sql = "SELECT nota FROM notas WHERE id = ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, notaId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getBigDecimal("nota");
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean modificarConAuditoria(int notaId, BigDecimal notaNueva, BigDecimal notaAnterior, 
                                         Usuario usuario, String motivo, Nota n) {
        String sqlUpdate = "UPDATE notas SET nota = ? WHERE id = ?";
        String sqlAudit = "INSERT INTO auditoria_notas(nota_id, alumno_id, curso_id, bimestre, nota_anterior, nota_nueva, usuario_id, usuario_nombre, cargo, motivo) " +
                          "VALUES(?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection cn = ConexionBD.getConexion()) {
            cn.setAutoCommit(false);
            
            try (PreparedStatement ps = cn.prepareStatement(sqlUpdate)) {
                ps.setBigDecimal(1, notaNueva);
                ps.setInt(2, notaId);
                ps.executeUpdate();
            }
            
            try (PreparedStatement ps = cn.prepareStatement(sqlAudit)) {
                ps.setInt(1, notaId);
                ps.setInt(2, n.getAlumnoId());
                ps.setInt(3, n.getCursoId());
                ps.setInt(4, n.getBimestre());
                ps.setBigDecimal(5, notaAnterior);
                ps.setBigDecimal(6, notaNueva);
                ps.setInt(7, usuario.getId());
                ps.setString(8, usuario.getNombres() + " " + usuario.getApellidos());
                ps.setString(9, usuario.getRol());
                ps.setString(10, motivo);
                ps.executeUpdate();
            }
            
            cn.commit();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 🚨 MÉTODO NUEVO: Obtener notas filtradas por grado y sección
    public List<Object[]> obtenerNotasPorAlumnoYGrado(int alumnoId, int grado, String seccion) {
        List<Object[]> lista = new ArrayList<>();
        String sql = "SELECT c.nombre AS curso, n.bimestre, n.nota " +
                     "FROM notas n " +
                     "INNER JOIN cursos c ON n.curso_id = c.id " +
                     "WHERE n.alumno_id = ? AND c.grado = ? AND c.seccion = ? " +
                     "ORDER BY c.nombre, n.bimestre";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, alumnoId);
            ps.setInt(2, grado);
            ps.setString(3, seccion);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Object[] fila = new Object[3];
                    fila[0] = rs.getString("curso");
                    fila[1] = rs.getInt("bimestre");
                    fila[2] = rs.getBigDecimal("nota");
                    lista.add(fila);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    public BigDecimal calcularPromedioGeneral(int alumnoId, int bimestreMax) {
        BigDecimal promedio = BigDecimal.ZERO;
        String sql = "SELECT AVG(nota) as promedio FROM notas WHERE alumno_id = ? AND bimestre <= ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, alumnoId);
            ps.setInt(2, bimestreMax);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    promedio = rs.getBigDecimal("promedio");
                    if (promedio == null) promedio = BigDecimal.ZERO;
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return promedio.setScale(2, BigDecimal.ROUND_HALF_UP);
    }

    public int calcularOrdenMerito(int alumnoId, String nivel, int grado, String seccion, int bimestreMax) {
        int orden = 0;
        String sql = "SELECT COUNT(*) + 1 AS orden FROM (" +
                     "  SELECT a.id, AVG(n.nota) as prom " +
                     "  FROM alumnos a " +
                     "  INNER JOIN notas n ON a.id = n.alumno_id " +
                     "  WHERE a.nivel = ? AND a.grado = ? AND a.seccion = ? AND n.bimestre <= ? " +
                     "  GROUP BY a.id " +
                     ") AS subquery " +
                     "WHERE prom > (SELECT AVG(nota) FROM notas WHERE alumno_id = ? AND bimestre <= ?)";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, nivel);
            ps.setInt(2, grado);
            ps.setString(3, seccion);
            ps.setInt(4, bimestreMax);
            ps.setInt(5, alumnoId);
            ps.setInt(6, bimestreMax);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) orden = rs.getInt("orden");
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return orden;
    }

    public int[] contarAprobadosDesaprobados(int alumnoId, int bimestre) {
        int[] stats = new int[2];
        String sql = "SELECT " +
                     "SUM(CASE WHEN nota >= 11 THEN 1 ELSE 0 END) AS aprobados, " +
                     "SUM(CASE WHEN nota < 11 THEN 1 ELSE 0 END) AS desaprobados " +
                     "FROM notas WHERE alumno_id = ? AND bimestre = ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, alumnoId);
            ps.setInt(2, bimestre);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats[0] = rs.getInt("aprobados");
                    stats[1] = rs.getInt("desaprobados");
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return stats;
    }
}