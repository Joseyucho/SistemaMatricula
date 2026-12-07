package com.escuela.servlet;

import com.escuela.dao.CursoDAO;
import com.escuela.facade.MatriculaFacade;
import com.escuela.modelo.Curso;
import com.escuela.modelo.Docente;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/CursoServlet")
public class CursoServlet extends HttpServlet {

    private final MatriculaFacade facade = new MatriculaFacade();
    private final CursoDAO cursoDAO = new CursoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("cursos", facade.listarCursos());
        req.setAttribute("docentes", facade.listarDocentes());
        req.getRequestDispatcher("/vistas/secretaria/cursos.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String accion = req.getParameter("accion");

        try {
            if ("registrar".equals(accion)) {
                Curso c = new Curso();
                c.setNombre(req.getParameter("nombre"));
                c.setNivel(req.getParameter("nivel"));
                c.setGrado(Integer.parseInt(req.getParameter("grado")));
                c.setSeccion(req.getParameter("seccion"));
                c.setDocenteId(Integer.parseInt(req.getParameter("docenteId")));
                
                // Manejo de horas (agregar :00 si es necesario)
                String horaIni = req.getParameter("horaInicio");
                String horaFin = req.getParameter("horaFin");
                c.setHoraInicio(horaIni.length() == 5 ? horaIni + ":00" : horaIni);
                c.setHoraFin(horaFin.length() == 5 ? horaFin + ":00" : horaFin);
                c.setDiaSemana(req.getParameter("diaSemana"));

                if (facade.registrarCurso(c)) {
                    req.getSession().setAttribute("msg", "✅ Curso registrado correctamente.");
                } else {
                    req.getSession().setAttribute("error", "❌ Error al registrar curso.");
                }
                
            } else if ("editar".equals(accion)) {
                // 🚨 PROCESO DE EDICIÓN
                Curso c = new Curso();
                c.setId(Integer.parseInt(req.getParameter("id")));
                c.setNombre(req.getParameter("nombre"));
                c.setNivel(req.getParameter("nivel"));
                c.setGrado(Integer.parseInt(req.getParameter("grado")));
                c.setSeccion(req.getParameter("seccion"));
                c.setDocenteId(Integer.parseInt(req.getParameter("docenteId")));
                
                String horaIni = req.getParameter("horaInicio");
                String horaFin = req.getParameter("horaFin");
                c.setHoraInicio(horaIni.length() == 5 ? horaIni + ":00" : horaIni);
                c.setHoraFin(horaFin.length() == 5 ? horaFin + ":00" : horaFin);
                c.setDiaSemana(req.getParameter("diaSemana"));

                if (cursoDAO.actualizar(c)) {
                    req.getSession().setAttribute("msg", "✅ Curso actualizado correctamente.");
                } else {
                    req.getSession().setAttribute("error", "❌ Error al actualizar curso.");
                }
            }
        } catch (Exception e) {
            req.getSession().setAttribute("error", "❌ Error: " + e.getMessage());
            e.printStackTrace();
        }
        
        resp.sendRedirect(req.getContextPath() + "/CursoServlet");
    }
}