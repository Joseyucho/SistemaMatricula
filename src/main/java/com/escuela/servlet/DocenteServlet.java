package com.escuela.servlet;

import com.escuela.dao.DocenteDAO;
import com.escuela.dao.AuditoriaDAO;
import com.escuela.facade.MatriculaFacade;
import com.escuela.modelo.Docente;
import com.escuela.modelo.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/DocenteServlet")
public class DocenteServlet extends HttpServlet {

    private final MatriculaFacade facade = new MatriculaFacade();
    private final DocenteDAO docenteDAO = new DocenteDAO();
    private final AuditoriaDAO auditoriaDAO = new AuditoriaDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("docentes", docenteDAO.listarTodos());
        req.getRequestDispatcher("/vistas/secretaria/docentes.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String accion = req.getParameter("accion");
        HttpSession session = req.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        try {
            if ("registrar".equals(accion)) {
                Docente d = new Docente();
                d.setDni(req.getParameter("dni"));
                d.setNombres(req.getParameter("nombres"));
                d.setApellidos(req.getParameter("apellidos"));
                d.setEspecialidad(req.getParameter("especialidad"));
                d.setTelefono(req.getParameter("telefono"));
                d.setEmail(req.getParameter("email"));
                
                String username = req.getParameter("username");
                String password = req.getParameter("password");

                if (facade.registrarDocenteConUsuario(d, username, password)) {
                    session.setAttribute("msg", "✅ Docente y Usuario registrados correctamente.");
                } else {
                    session.setAttribute("error", "❌ Error al registrar. Verifique si el usuario ya existe.");
                }
                resp.sendRedirect(req.getContextPath() + "/DocenteServlet");

            } else if ("editar".equals(accion)) {
                int docenteId = Integer.parseInt(req.getParameter("id"));
                String motivo = req.getParameter("motivo");
                
                Docente anterior = docenteDAO.buscarPorId(docenteId);
                String datosViejos = "DNI: " + anterior.getDni() + ", Nombre: " + anterior.getNombres() + " " + anterior.getApellidos();
                
                Docente d = new Docente();
                d.setId(docenteId);
                d.setDni(req.getParameter("dni"));
                d.setNombres(req.getParameter("nombres"));
                d.setApellidos(req.getParameter("apellidos"));
                d.setEspecialidad(req.getParameter("especialidad"));
                d.setTelefono(req.getParameter("telefono"));
                d.setEmail(req.getParameter("email"));
                
                String datosNuevos = "DNI: " + d.getDni() + ", Nombre: " + d.getNombres() + " " + d.getApellidos();
                
                if (docenteDAO.actualizar(d)) {
                    String ip = req.getRemoteAddr();
                    auditoriaDAO.registrarModificacionDocente(docenteId, usuario, motivo, datosViejos, datosNuevos, ip);
                    session.setAttribute("msg", "✅ Docente actualizado y cambio registrado en auditoría.");
                } else {
                    session.setAttribute("error", "❌ Error al actualizar.");
                }
                resp.sendRedirect(req.getContextPath() + "/DocenteServlet");
                
            } else if ("activar".equals(accion) || "baja".equals(accion)) {
                int docenteId = Integer.parseInt(req.getParameter("id"));
                String motivo = req.getParameter("motivo");
                String nuevoEstado = "activar".equals(accion) ? "ACTIVO" : "INACTIVO";
                
                Docente anterior = docenteDAO.buscarPorId(docenteId);
                String datosViejos = "Estado: " + anterior.getEstado();
                
                if (docenteDAO.cambiarEstado(docenteId, nuevoEstado)) {
                    String ip = req.getRemoteAddr();
                    auditoriaDAO.registrarModificacionDocente(docenteId, usuario, motivo, datosViejos, "Estado: " + nuevoEstado, ip);
                    session.setAttribute("msg", "✅ Docente " + (nuevoEstado.equals("ACTIVO") ? "activado" : "dado de baja") + " correctamente.");
                } else {
                    session.setAttribute("error", "❌ Error al cambiar el estado del docente.");
                }
                resp.sendRedirect(req.getContextPath() + "/DocenteServlet");
                
            } else if ("eliminar".equals(accion)) {
                // 🚨 NUEVA ACCIÓN: Eliminar (lógicamente)
                int docenteId = Integer.parseInt(req.getParameter("id"));
                String motivo = req.getParameter("motivo");
                
                Docente anterior = docenteDAO.buscarPorId(docenteId);
                String datosViejos = "Estado: " + anterior.getEstado() + ", Nombre: " + anterior.getNombres() + " " + anterior.getApellidos();
                
                if (docenteDAO.eliminarLogico(docenteId)) {
                    String ip = req.getRemoteAddr();
                    auditoriaDAO.registrarModificacionDocente(docenteId, usuario, motivo, datosViejos, "Estado: ELIMINADO", ip);
                    session.setAttribute("msg", "🗑️ Docente eliminado correctamente (baja lógica).");
                } else {
                    session.setAttribute("error", "❌ Error al eliminar el docente.");
                }
                resp.sendRedirect(req.getContextPath() + "/DocenteServlet");
            }
        } catch (Exception e) {
            session.setAttribute("error", "❌ Error: " + e.getMessage());
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/DocenteServlet");
        }
    }
}