package com.escuela.servlet;

import com.escuela.dao.AlumnoDAO;
import com.escuela.dao.BimestreDAO;
import com.escuela.dao.CursoDAO;
import com.escuela.dao.NotaDAO;
import com.escuela.dao.DocenteDAO;
import com.escuela.facade.MatriculaFacade;
import com.escuela.modelo.Alumno;
import com.escuela.modelo.Curso;
import com.escuela.modelo.Nota;
import com.escuela.modelo.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

@WebServlet("/NotaServlet")
public class NotaServlet extends HttpServlet {

    private static final int MINIMO_DEUDA_BLOQUEO = 3;
    
    private final MatriculaFacade facade = new MatriculaFacade();
    private final NotaDAO notaDAO = new NotaDAO();
    private final CursoDAO cursoDAO = new CursoDAO();
    private final AlumnoDAO alumnoDAO = new AlumnoDAO();
    private final DocenteDAO docenteDAO = new DocenteDAO();
    private final BimestreDAO bimestreDAO = new BimestreDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        Usuario usuario = (session != null) ? (Usuario) session.getAttribute("usuario") : null;

        if (usuario == null) {
            resp.sendRedirect(req.getContextPath() + "/vistas/login.jsp");
            return;
        }

        try {
            String nivel = req.getParameter("nivel");
            String gradoStr = req.getParameter("grado");
            String seccion = req.getParameter("seccion");
            String dni = req.getParameter("dni");
            String bimestreStr = req.getParameter("bimestre");
            
            int grado = 0;
            if (gradoStr != null && !gradoStr.trim().isEmpty()) {
                grado = Integer.parseInt(gradoStr);
            }
            
            int bimestre = 1;
            if (bimestreStr != null && !bimestreStr.trim().isEmpty()) {
                bimestre = Integer.parseInt(bimestreStr);
            }
            req.setAttribute("bimestreActual", bimestre);
            
            // 🚨 VALIDAR SI EL BIMESTRE ESTÁ ABIERTO Y DÍAS RESTANTES
            boolean bimestreAbierto = bimestreDAO.estaHabilitado(bimestre);
            req.setAttribute("bimestreAbierto", bimestreAbierto);
            
            if (bimestreAbierto) {
                int diasRestantes = bimestreDAO.obtenerDiasRestantes(bimestre);
                req.setAttribute("diasRestantes", diasRestantes);
            }

            List<Curso> cursosFiltrados = new ArrayList<>();
            boolean tieneNivel = false;

            if ("DOCENTE".equals(usuario.getRol())) {
                int docenteId = docenteDAO.buscarIdPorUsuario(usuario.getId());
                List<Curso> misCursos = cursoDAO.listarPorDocente(docenteId);
                
                Set<String> cursosVistos = new HashSet<>();
                Set<Integer> gradosUnicos = new HashSet<>();
                Set<String> nivelesUnicos = new HashSet<>();
                
                for (Curso c : misCursos) {
                    String clave = c.getNombre() + "|" + c.getNivel() + "|" + c.getGrado() + "|" + c.getSeccion();
                    if (cursosVistos.add(clave)) {
                        cursosFiltrados.add(c);
                    }
                    gradosUnicos.add(c.getGrado());
                    nivelesUnicos.add(c.getNivel());
                }
                
                req.setAttribute("cursos", cursosFiltrados);
                req.setAttribute("gradosUnicos", new ArrayList<>(gradosUnicos));
                req.setAttribute("nivelesUnicos", new ArrayList<>(nivelesUnicos));
                
                if ((nivel == null || nivel.isEmpty()) && !cursosFiltrados.isEmpty()) {
                    Curso primerCurso = cursosFiltrados.get(0);
                    nivel = primerCurso.getNivel();
                    grado = primerCurso.getGrado();
                    seccion = primerCurso.getSeccion();
                }
                
                req.setAttribute("nivelDefault", nivel);
                req.setAttribute("gradoDefault", grado);
                req.setAttribute("seccionDefault", seccion);
                
                for (Curso c : cursosFiltrados) {
                    if (c.getNivel().equals(nivel) && c.getGrado() == grado) {
                        tieneNivel = true;
                        break;
                    }
                }
                
                if (!tieneNivel && nivel != null) {
                    req.setAttribute("advertencia", "⚠️ No tienes asignado el curso para " + nivel + " " + grado + "°. Por favor selecciona un grado en el que sí enseñes.");
                }
                
            } else {
                cursosFiltrados = cursoDAO.listarTodos();
                req.setAttribute("cursos", cursosFiltrados);
                tieneNivel = true;
            }

            if (tieneNivel && nivel != null && !nivel.isEmpty() && grado > 0) {
                List<Alumno> alumnos = alumnoDAO.buscarDinamico(nivel, grado, seccion, dni);
                req.setAttribute("alumnos", alumnos);
                req.setAttribute("deudas", alumnoDAO.mapaDeudaMensualidades());
            }

            req.getRequestDispatcher("/vistas/admin/notas.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Error al cargar la vista de notas", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        if (usuario == null) {
            resp.sendRedirect(req.getContextPath() + "/vistas/login.jsp");
            return;
        }

        String nivel = req.getParameter("nivel");
        String grado = req.getParameter("grado");
        String seccion = req.getParameter("seccion");
        String dni = req.getParameter("dni");
        String bimestreStr = req.getParameter("bimestre");
        String cursoIdStr = req.getParameter("cursoId");
        String notaStr = req.getParameter("nota");
        
        int bimestre = 1;
        if (bimestreStr != null && !bimestreStr.trim().isEmpty()) {
            bimestre = Integer.parseInt(bimestreStr);
        }

        try {
            // Bloqueo si el bimestre está cerrado
            if (!bimestreDAO.estaHabilitado(bimestre)) {
                session.setAttribute("error", "🔒 El Bimestre " + bimestre + " aún no está habilitado para el ingreso de notas.");
                resp.sendRedirect(req.getContextPath() + "/NotaServlet?bimestre=" + bimestre);
                return;
            }
            
            if (cursoIdStr == null || cursoIdStr.isEmpty() || cursoIdStr.equals("0")) {
                throw new IllegalArgumentException("Debe seleccionar un curso válido.");
            }
            if (notaStr == null || notaStr.isEmpty()) {
                throw new IllegalArgumentException("Debe ingresar una nota.");
            }

            int alumnoId = Integer.parseInt(req.getParameter("alumnoId"));
            int cursoId = Integer.parseInt(cursoIdStr);
            double notaDouble = Double.parseDouble(notaStr);

            if (notaDouble < 0 || notaDouble > 20) {
                throw new IllegalArgumentException("La nota debe estar entre 0 y 20.");
            }

            if ("DOCENTE".equals(usuario.getRol())) {
                int docenteId = docenteDAO.buscarIdPorUsuario(usuario.getId());
                Curso c = cursoDAO.buscarPorId(cursoId);
                if (c == null || c.getDocenteId() != docenteId) {
                    session.setAttribute("error", "⛔ No tienes permiso para registrar notas en este curso.");
                    resp.sendRedirect(req.getContextPath() + "/NotaServlet");
                    return;
                }
            }

            int notaIdExistente = notaDAO.existeNota(alumnoId, cursoId, bimestre);
            if (notaIdExistente > 0) {
                req.setAttribute("requiereMotivo", true);
                req.setAttribute("notaId", notaIdExistente);
                req.setAttribute("alumnoId", alumnoId);
                req.setAttribute("cursoId", cursoId);
                req.setAttribute("bimestre", bimestre);
                req.setAttribute("nuevaNota", notaDouble);
                req.getRequestDispatcher("/vistas/admin/motivo_modificacion.jsp").forward(req, resp);
                return;
            }

            int mesesDeuda = facade.mesesAdeudados(alumnoId);
            if (mesesDeuda >= MINIMO_DEUDA_BLOQUEO) {
                session.setAttribute("error", "🔒 El alumno tiene " + mesesDeuda + 
                        " mensualidad(es) vencida(s). No se puede registrar la nota.");
            } else {
                Nota nota = new Nota();
                nota.setAlumnoId(alumnoId);
                nota.setCursoId(cursoId);
                nota.setBimestre(bimestre);
                nota.setNota(BigDecimal.valueOf(notaDouble)); 

                if (notaDAO.insertar(nota)) {
                    session.setAttribute("msg", "✅ Nota registrada correctamente.");
                } else {
                    session.setAttribute("error", "❌ No se pudo registrar la nota.");
                }
            }

        } catch (NumberFormatException e) {
            session.setAttribute("error", "❌ Error: Datos inválidos.");
        } catch (Exception e) {
            session.setAttribute("error", "❌ Error: " + e.getMessage());
        }

        resp.sendRedirect(req.getContextPath() + "/NotaServlet?nivel=" + (nivel != null ? nivel : "") + 
                          "&grado=" + (grado != null ? grado : "") + 
                          "&seccion=" + (seccion != null ? seccion : "") + 
                          "&dni=" + (dni != null ? dni : "") + 
                          "&bimestre=" + bimestre);
    }
}