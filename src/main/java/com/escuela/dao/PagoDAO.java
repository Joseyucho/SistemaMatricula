package com.escuela.dao;

import com.escuela.conexion.ConexionBD;
import com.escuela.modelo.Pago;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class PagoDAO {

    public boolean revertirPago(int pagoId, String motivo) {
        String sql = "UPDATE pagos SET estado = 'PENDIENTE', fecha_pago = NULL, registrado_por = NULL, motivo_anulacion = ? WHERE id = ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, motivo);
            ps.setInt(2, pagoId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Pago obtenerPagoPorId(int id) {
        Pago p = null;
        String sql = "SELECT * FROM pagos WHERE id = ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    p = new Pago();
                    p.setId(rs.getInt("id"));
                    p.setAlumnoId(rs.getInt("alumno_id"));
                    p.setConcepto(rs.getString("concepto"));
                    p.setMes(rs.getInt("mes"));
                    p.setAnio(rs.getInt("anio"));
                    p.setMonto(rs.getBigDecimal("monto"));
                    p.setEstado(rs.getString("estado"));
                    java.sql.Date fecha = rs.getDate("fecha_pago");
                    if (fecha != null) p.setFechaPago(fecha);
                    p.setMotivoAnulacion(rs.getString("motivo_anulacion")); // 🚨 TRAEMOS EL MOTIVO
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return p;
    }

    // Los demás métodos (registrarPago, listarPorAlumno, etc.) se mantienen igual
    public boolean registrarPago(int calendarioId, int alumnoId, BigDecimal monto, int usuarioId) {
        String sql = "UPDATE pagos SET estado = 'PAGADO', fecha_pago = CURDATE(), monto = ?, registrado_por = ?, motivo_anulacion = NULL WHERE id = ? AND alumno_id = ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setBigDecimal(1, monto);
            ps.setInt(2, usuarioId);
            ps.setInt(3, calendarioId);
            ps.setInt(4, alumnoId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Pago> listarPorAlumno(int alumnoId) {
        List<Pago> lista = new ArrayList<>();
        String sql = "SELECT * FROM pagos WHERE alumno_id = ? ORDER BY anio, mes";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, alumnoId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Pago p = new Pago();
                    p.setId(rs.getInt("id"));
                    p.setAlumnoId(rs.getInt("alumno_id"));
                    p.setConcepto(rs.getString("concepto"));
                    p.setMes(rs.getInt("mes"));
                    p.setAnio(rs.getInt("anio"));
                    p.setMonto(rs.getBigDecimal("monto"));
                    p.setEstado(rs.getString("estado"));
                    java.sql.Date fecha = rs.getDate("fecha_pago");
                    if (fecha != null) p.setFechaPago(fecha);
                    p.setMotivoAnulacion(rs.getString("motivo_anulacion"));
                    lista.add(p);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    public int obtenerMesMasAntiguoPendiente(int alumnoId) {
        int mesAntiguo = 0;
        String sql = "SELECT MIN(mes) as mes_min FROM pagos WHERE alumno_id = ? AND estado IN ('PENDIENTE', 'VENCIDO')";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, alumnoId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) mesAntiguo = rs.getInt("mes_min");
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return mesAntiguo;
    }

    public void generarMensualidades(int alumnoId, int anio, BigDecimal monto) {
        String sql = "INSERT INTO pagos(alumno_id, concepto, mes, anio, monto, estado) VALUES(?, 'MENSUALIDAD', ?, ?, ?, 'PENDIENTE')";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            for (int mes = 3; mes <= 12; mes++) {
                ps.setInt(1, alumnoId);
                ps.setInt(2, mes);
                ps.setInt(3, anio);
                ps.setBigDecimal(4, monto);
                ps.addBatch();
            }
            ps.executeBatch();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public int contarMensualidadesImpagas(int alumnoId) {
        String sql = "SELECT COUNT(*) FROM pagos WHERE alumno_id = ? AND concepto = 'MENSUALIDAD' AND estado IN ('PENDIENTE', 'VENCIDO')";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, alumnoId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }
}