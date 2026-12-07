package com.escuela.dao;

import com.escuela.conexion.ConexionBD;
import com.escuela.modelo.Alumno;
import com.escuela.modelo.Curso;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AlumnoDAO {

    // 1. Insertar un alumno y recuperar su ID generado
    public boolean insertar(Alumno a) throws SQLException {
        String sql = "INSERT INTO alumnos(dni, nombres, apellidos, fecha_nac, direccion, telefono, apoderado, nivel, grado, seccion, estado, fecha_matricula) " +
                     "VALUES(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'ACTIVO', CURDATE())";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            ps.setString(1, a.getDni());
            ps.setString(2, a.getNombres());
            ps.setString(3, a.getApellidos());
            
            if (a.getFechaNacimiento() != null) {
                ps.setDate(4, a.getFechaNacimiento());
            } else {
                ps.setNull(4, java.sql.Types.DATE);
            }
            
            ps.setString(5, a.getDireccion());
            ps.setString(6, a.getTelefono());
            ps.setString(7, a.getApoderado());
            ps.setString(8, a.getNivel());
            ps.setInt(9, a.getGrado());
            ps.setString(10, a.getSeccion());
            
            int filas = ps.executeUpdate();
            
            if (filas > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        a.setId(rs.getInt(1)); // Asignamos el ID al objeto
                    }
                }
                return true;
            }
            return false;
        }
    }

    // 2. Actualizar datos del alumno (Usado en la auditoría)
    public boolean actualizar(Alumno a) {
        String sql = "UPDATE alumnos SET dni = ?, nombres = ?, apellidos = ?, direccion = ?, " +
                     "telefono = ?, apoderado = ?, nivel = ?, grado = ?, seccion = ? WHERE id = ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, a.getDni());
            ps.setString(2, a.getNombres());
            ps.setString(3, a.getApellidos());
            ps.setString(4, a.getDireccion());
            ps.setString(5, a.getTelefono());
            ps.setString(6, a.getApoderado());
            ps.setString(7, a.getNivel());
            ps.setInt(8, a.getGrado());
            ps.setString(9, a.getSeccion());
            ps.setInt(10, a.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 3. Buscar un alumno por su ID (Para editar o ver pagos)
    public Alumno buscarPorId(int id) {
        Alumno a = null;
        String sql = "SELECT * FROM alumnos WHERE id = ?";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    a = new Alumno();
                    a.setId(rs.getInt("id"));
                    a.setDni(rs.getString("dni"));
                    a.setNombres(rs.getString("nombres"));
                    a.setApellidos(rs.getString("apellidos"));
                    a.setDireccion(rs.getString("direccion"));
                    a.setTelefono(rs.getString("telefono"));
                    a.setApoderado(rs.getString("apoderado"));
                    a.setNivel(rs.getString("nivel"));
                    a.setGrado(rs.getInt("grado"));
                    a.setSeccion(rs.getString("seccion"));
                    a.setEstado(rs.getString("estado"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return a;
    }

    // 4. Listar a todos los alumnos
    public List<Alumno> listarTodos() {
        List<Alumno> lista = new ArrayList<>();
        String sql = "SELECT * FROM alumnos ORDER BY apellidos";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Alumno a = new Alumno();
                a.setId(rs.getInt("id"));
                a.setDni(rs.getString("dni"));
                a.setNombres(rs.getString("nombres"));
                a.setApellidos(rs.getString("apellidos"));
                a.setNivel(rs.getString("nivel"));
                a.setGrado(rs.getInt("grado"));
                a.setSeccion(rs.getString("seccion"));
                a.setEstado(rs.getString("estado"));
                a.setApoderado(rs.getString("apoderado"));
                lista.add(a);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    // 5. Búsqueda dinámica (Nivel, Grado, Sección, DNI) para Notas y Tesorería
    public List<Alumno> buscarDinamico(String nivel, int grado, String seccion, String dni) {
        List<Alumno> lista = new ArrayList<>();
        
        String nivelLimpio = (nivel != null) ? nivel.trim() : "";
        String seccionLimpia = (seccion != null) ? seccion.trim() : "";
        String dniLimpio = (dni != null) ? dni.trim() : "";

        StringBuilder sql = new StringBuilder("SELECT * FROM alumnos WHERE 1=1 ");
        
        if (!nivelLimpio.isEmpty()) sql.append("AND nivel = ? ");
        if (grado > 0) sql.append("AND grado = ? ");
        if (!seccionLimpia.isEmpty()) sql.append("AND seccion = ? ");
        if (!dniLimpio.isEmpty()) sql.append("AND dni = ? ");
        
        sql.append("ORDER BY apellidos");

        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql.toString())) {
             
            int index = 1;
            if (!nivelLimpio.isEmpty()) ps.setString(index++, nivelLimpio);
            if (grado > 0) ps.setInt(index++, grado);
            if (!seccionLimpia.isEmpty()) ps.setString(index++, seccionLimpia);
            if (!dniLimpio.isEmpty()) ps.setString(index++, dniLimpio);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Alumno a = new Alumno();
                    a.setId(rs.getInt("id"));
                    a.setDni(rs.getString("dni"));
                    a.setNombres(rs.getString("nombres"));
                    a.setApellidos(rs.getString("apellidos"));
                    a.setNivel(rs.getString("nivel"));
                    a.setGrado(rs.getInt("grado"));
                    a.setSeccion(rs.getString("seccion"));
                    a.setEstado(rs.getString("estado"));
                    lista.add(a);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    // 6. Obtener mapa de deudas de mensualidades (para bloqueo de notas)
    // 🚨 Solo cuenta los meses anteriores al actual para no bloquear por deudas futuras
    public Map<Integer, Integer> mapaDeudaMensualidades() {
        Map<Integer, Integer> deudas = new HashMap<>();
        String sql = "SELECT alumno_id, COUNT(*) as meses FROM pagos " +
                     "WHERE concepto = 'MENSUALIDAD' AND estado IN ('PENDIENTE', 'VENCIDO') " +
                     "AND (anio < YEAR(CURDATE()) OR (anio = YEAR(CURDATE()) AND mes < MONTH(CURDATE()))) " +
                     "GROUP BY alumno_id";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                deudas.put(rs.getInt("alumno_id"), rs.getInt("meses"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return deudas;
    }

    // 7. Contar meses adeudados de un alumno específico
    public int contarMesesAdeudados(int alumnoId) {
        String sql = "SELECT COUNT(*) FROM pagos WHERE alumno_id = ? AND concepto = 'MENSUALIDAD' AND estado IN ('PENDIENTE', 'VENCIDO') " +
                     "AND (anio < YEAR(CURDATE()) OR (anio = YEAR(CURDATE()) AND mes < MONTH(CURDATE())))";
        try (Connection cn = ConexionBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, alumnoId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}