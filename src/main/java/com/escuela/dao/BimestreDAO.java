package com.escuela.dao;

import com.escuela.conexion.ConexionBD;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.HashMap;
import java.util.Map;

public class BimestreDAO {

    // Verifica si el bimestre está habilitado y no ha pasado más de 7 días (calendario)
    public boolean estaHabilitado(int bimestre) {
        String sql = "SELECT habilitado, fecha_habilitacion FROM control_bimestres " +
                     "WHERE bimestre = ? AND anio = YEAR(CURDATE())";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, bimestre);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    boolean habilitado = rs.getInt("habilitado") == 1;
                    java.sql.Timestamp fechaHab = rs.getTimestamp("fecha_habilitacion");
                    
                    if (habilitado && fechaHab != null) {
                        // 🚨 CORRECCIÓN: Comparar días calendario usando LocalDate
                        LocalDate fechaHabilitacion = fechaHab.toLocalDateTime().toLocalDate();
                        LocalDate hoy = LocalDate.now();
                        
                        long diasTranscurridos = ChronoUnit.DAYS.between(fechaHabilitacion, hoy);
                        
                        // Si han pasado 7 días o más, se cierra automáticamente
                        if (diasTranscurridos >= 7) {
                            cerrarBimestre(bimestre); 
                            return false;
                        }
                        return true;
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Calcula cuántos días quedan de los 7
    public int obtenerDiasRestantes(int bimestre) {
        String sql = "SELECT fecha_habilitacion FROM control_bimestres " +
                     "WHERE bimestre = ? AND anio = YEAR(CURDATE()) AND habilitado = 1";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, bimestre);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    java.sql.Timestamp fechaHab = rs.getTimestamp("fecha_habilitacion");
                    if (fechaHab != null) {
                        // 🚨 CORRECCIÓN: Comparar días calendario usando LocalDate
                        LocalDate fechaHabilitacion = fechaHab.toLocalDateTime().toLocalDate();
                        LocalDate hoy = LocalDate.now();
                        
                        long diasTranscurridos = ChronoUnit.DAYS.between(fechaHabilitacion, hoy);
                        
                        int restantes = 7 - (int) diasTranscurridos;
                        return Math.max(0, restantes); // Nunca menor a 0
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public boolean habilitarBimestre(int bimestre, int adminId) {
        String sql = "UPDATE control_bimestres SET habilitado = 1, fecha_habilitacion = NOW(), habilitado_por = ? " +
                     "WHERE bimestre = ? AND anio = YEAR(CURDATE())";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, adminId);
            ps.setInt(2, bimestre);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean cerrarBimestre(int bimestre) {
        String sql = "UPDATE control_bimestres SET habilitado = 0, fecha_cierre = NOW() " +
                     "WHERE bimestre = ? AND anio = YEAR(CURDATE())";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, bimestre);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public Map<Integer, Boolean> obtenerEstadoBimestres() {
        Map<Integer, Boolean> mapa = new HashMap<>();
        String sql = "SELECT bimestre, habilitado FROM control_bimestres WHERE anio = YEAR(CURDATE())";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                mapa.put(rs.getInt("bimestre"), rs.getInt("habilitado") == 1);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return mapa;
    }
}