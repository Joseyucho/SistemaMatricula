package com.escuela.servlet;

import com.escuela.dao.AlumnoDAO;
import com.escuela.dao.AuditoriaDAO;
import com.escuela.facade.MatriculaFacade;
import com.escuela.modelo.Alumno;
import com.escuela.modelo.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.Objects;

@WebServlet("/AlumnoServlet")
public class AlumnoServlet extends HttpServlet {
    
    private final MatriculaFacade facade = new MatriculaFacade();
    private final AlumnoDAO alumnoDAO = new AlumnoDAO();
    private final AuditoriaDAO auditoriaDAO = new AuditoriaDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("alumnos", facade.listarAlumnos());
        req.getRequestDispatcher("/vistas/secretaria/alumnos.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String accion = req.getParameter("accion");
        HttpSession session = req.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        try {
            if ("registrar".equals(accion)) {
                Alumno a = new Alumno();
                a.setDni(req.getParameter("dni"));
                a.setNombres(req.getParameter("nombres"));
                a.setApellidos(req.getParameter("apellidos"));
                a.setDireccion(req.getParameter("direccion"));
                a.setTelefono(req.getParameter("telefono"));
                a.setApoderado(req.getParameter("apoderado"));
                a.setNivel(req.getParameter("nivel"));
                a.setGrado(Integer.parseInt(req.getParameter("grado")));
                a.setSeccion(req.getParameter("seccion"));
                a.setFechaNacimiento(null);

                if (facade.matricularAlumno(a)) {
                    session.setAttribute("msg", "✅ Alumno matriculado correctamente.");
                } else {
                    session.setAttribute("error", "❌ Error al matricular.");
                }
                resp.sendRedirect(req.getContextPath() + "/AlumnoServlet");

            } else if ("editar".equals(accion)) {
                int alumnoId = Integer.parseInt(req.getParameter("id"));
                String motivo = req.getParameter("motivo");
                
                // 1. Obtener los datos antiguos
                Alumno anterior = alumnoDAO.buscarPorId(alumnoId);
                
                // 2. Crear el objeto con los nuevos datos
                Alumno a = new Alumno();
                a.setId(alumnoId);
                a.setDni(req.getParameter("dni"));
                a.setNombres(req.getParameter("nombres"));
                a.setApellidos(req.getParameter("apellidos"));
                a.setDireccion(req.getParameter("direccion"));
                a.setTelefono(req.getParameter("telefono"));
                a.setApoderado(req.getParameter("apoderado"));
                a.setNivel(req.getParameter("nivel"));
                a.setGrado(Integer.parseInt(req.getParameter("grado")));
                a.setSeccion(req.getParameter("seccion"));
                
                // 3. 🚨 GENERAR EL DIFERENCIAL (ANTES Y DESPUÉS)
                StringBuilder sbAntes = new StringBuilder();
                StringBuilder sbDespues = new StringBuilder();
                
                if (!Objects.equals(anterior.getDni(), a.getDni())) {
                    sbAntes.append("DNI: ").append(anterior.getDni()).append("; ");
                    sbDespues.append("DNI: ").append(a.getDni()).append("; ");
                }
                if (!Objects.equals(anterior.getNombres(), a.getNombres())) {
                    sbAntes.append("Nombres: ").append(anterior.getNombres()).append("; ");
                    sbDespues.append("Nombres: ").append(a.getNombres()).append("; ");
                }
                if (!Objects.equals(anterior.getApellidos(), a.getApellidos())) {
                    sbAntes.append("Apellidos: ").append(anterior.getApellidos()).append("; ");
                    sbDespues.append("Apellidos: ").append(a.getApellidos()).append("; ");
                }
                if (!Objects.equals(anterior.getDireccion(), a.getDireccion())) {
                    sbAntes.append("Dirección: ").append(anterior.getDireccion() != null ? anterior.getDireccion() : "VACÍO").append("; ");
                    sbDespues.append("Dirección: ").append(a.getDireccion() != null ? a.getDireccion() : "VACÍO").append("; ");
                }
                if (!Objects.equals(anterior.getTelefono(), a.getTelefono())) {
                    sbAntes.append("Teléfono: ").append(anterior.getTelefono() != null ? anterior.getTelefono() : "VACÍO").append("; ");
                    sbDespues.append("Teléfono: ").append(a.getTelefono() != null ? a.getTelefono() : "VACÍO").append("; ");
                }
                if (!Objects.equals(anterior.getApoderado(), a.getApoderado())) {
                    sbAntes.append("Apoderado: ").append(anterior.getApoderado() != null ? anterior.getApoderado() : "VACÍO").append("; ");
                    sbDespues.append("Apoderado: ").append(a.getApoderado() != null ? a.getApoderado() : "VACÍO").append("; ");
                }
                if (!Objects.equals(anterior.getNivel(), a.getNivel())) {
                    sbAntes.append("Nivel: ").append(anterior.getNivel()).append("; ");
                    sbDespues.append("Nivel: ").append(a.getNivel()).append("; ");
                }
                if (anterior.getGrado() != a.getGrado()) {
                    sbAntes.append("Grado: ").append(anterior.getGrado()).append("°; ");
                    sbDespues.append("Grado: ").append(a.getGrado()).append("°; ");
                }
                if (!Objects.equals(anterior.getSeccion(), a.getSeccion())) {
                    sbAntes.append("Sección: ").append(anterior.getSeccion()).append("; ");
                    sbDespues.append("Sección: ").append(a.getSeccion()).append("; ");
                }
                
                // Si por alguna razón no hubo cambios
                if (sbAntes.length() == 0) {
                    sbAntes.append("Sin cambios detectados");
                    sbDespues.append("Sin cambios detectados");
                }

                String datosViejos = sbAntes.toString();
                String datosNuevos = sbDespues.toString();
                
                // 4. Actualizar en Base de Datos y guardar auditoría
                if (alumnoDAO.actualizar(a)) {
                    String ip = req.getRemoteAddr();
                    auditoriaDAO.registrarModificacionAlumno(alumnoId, usuario, motivo, datosViejos, datosNuevos, ip);
                    session.setAttribute("msg", "✅ Alumno actualizado y cambio registrado en auditoría.");
                } else {
                    session.setAttribute("error", "❌ Error al actualizar.");
                }
                resp.sendRedirect(req.getContextPath() + "/AlumnoServlet");
            }
        } catch (Exception e) {
            session.setAttribute("error", "❌ Error: " + e.getMessage());
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/AlumnoServlet");
        }
    }
}