package com.escuela.servlet;

import com.escuela.dao.NotaDAO;
import com.escuela.facade.MatriculaFacade;
import com.escuela.modelo.Alumno;
import com.escuela.util.ReporteUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.InputStream;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/LibretaServlet")
public class LibretaServlet extends HttpServlet {

    private final MatriculaFacade matFacade = new MatriculaFacade();
    private final NotaDAO notaDAO = new NotaDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        // Aquí podrías dejar la validación de ADMIN/DIRECTOR si lo deseas

        try {
            int alumnoId = Integer.parseInt(req.getParameter("alumnoId"));
            String bimestreStr = req.getParameter("bimestre");
            int bimestreMax = 1;
            if (bimestreStr != null && !bimestreStr.trim().isEmpty()) {
                bimestreMax = Integer.parseInt(bimestreStr);
            }
            
            Alumno alumno = matFacade.buscarAlumno(alumnoId);
            
            // Obtener notas filtradas por grado y sección
            List<Object[]> notas = notaDAO.obtenerNotasPorAlumnoYGrado(alumnoId, alumno.getGrado(), alumno.getSeccion());
            
            BigDecimal promedioGeneral = notaDAO.calcularPromedioGeneral(alumnoId, bimestreMax);
            int ordenMerito = notaDAO.calcularOrdenMerito(alumnoId, alumno.getNivel(), alumno.getGrado(), alumno.getSeccion(), bimestreMax);
            int[] statsBimestre = notaDAO.contarAprobadosDesaprobados(alumnoId, bimestreMax);

            String veredicto = (promedioGeneral.doubleValue() >= 11) ? "PROMOVIDO" : "REPITE EL GRADO";

            Map<String, Object> parametros = new HashMap<>();
            parametros.put("NOMBRE_ALUMNO", alumno.getNombres() + " " + alumno.getApellidos());
            parametros.put("DNI", alumno.getDni());
            parametros.put("NIVEL", alumno.getNivel());
            parametros.put("GRADO", String.valueOf(alumno.getGrado()));
            parametros.put("SECCION", alumno.getSeccion());
            parametros.put("BIMESTRE_MAX", String.valueOf(bimestreMax));
            parametros.put("PROMEDIO", promedioGeneral.toString());
            parametros.put("ORDEN_MERITO", String.valueOf(ordenMerito));
            parametros.put("APROBADOS", String.valueOf(statsBimestre[0]));
            parametros.put("DESAPROBADOS", String.valueOf(statsBimestre[1]));
            parametros.put("VEREDICTO", veredicto);

            // 🚨 CARGAMOS LA IMAGEN Y LA PASAMOS AL REPORTE
            InputStream logoStream = getServletContext().getResourceAsStream("/img/logo_ritela.png");
            if (logoStream != null) {
                parametros.put("LOGO", logoStream);
            } else {
                System.err.println("⚠️ Advertencia: No se encontró la imagen en /img/logo_ritela.png");
            }

            ReporteUtil.generarPDFConLista(resp, "libreta_notas.jrxml", parametros, notas, "Libreta_Notas.pdf");

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error al generar la libreta: " + e.getMessage());
        }
    }
}