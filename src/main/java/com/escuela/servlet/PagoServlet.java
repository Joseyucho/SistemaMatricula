package com.escuela.servlet;

import com.escuela.dao.AlumnoDAO;
import com.escuela.facade.MatriculaFacade;
import com.escuela.facade.PagoFacade;
import com.escuela.modelo.Alumno;
import com.escuela.modelo.Pago;
import com.escuela.modelo.Usuario;
import com.escuela.util.ReporteUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/PagoServlet")
public class PagoServlet extends HttpServlet {
    private final PagoFacade pagoFacade = new PagoFacade();
    private final MatriculaFacade matFacade = new MatriculaFacade();
    private final AlumnoDAO alumnoDAO = new AlumnoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String idStr = req.getParameter("alumnoId");
        String nivel = req.getParameter("nivel");
        String gradoStr = req.getParameter("grado");
        String seccion = req.getParameter("seccion");
        String dni = req.getParameter("dni");
        int grado = (gradoStr != null && !gradoStr.isEmpty()) ? Integer.parseInt(gradoStr) : 0;

        if (nivel != null || grado > 0 || seccion != null || dni != null) {
            req.setAttribute("resultados", alumnoDAO.buscarDinamico(nivel, grado, seccion, dni));
        }

        if (idStr != null && !idStr.isEmpty()) {
            try {
                int alumnoId = Integer.parseInt(idStr);
                List<Pago> pagos = pagoFacade.estadoCuenta(alumnoId);
                
                if (pagos == null || pagos.isEmpty()) {
                    pagoFacade.generarCuotasAutomaticas(alumnoId, java.time.LocalDate.now().getYear(), new BigDecimal("250.00"));
                    pagos = pagoFacade.estadoCuenta(alumnoId);
                }

                req.setAttribute("pagos", pagos);
                req.setAttribute("alumnoSel", matFacade.buscarAlumno(alumnoId));
            } catch (Exception e) {
                req.setAttribute("error", "Error: " + e.getMessage());
                e.printStackTrace();
            }
        }
        req.getRequestDispatcher("/vistas/tesoreria/pagos.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();
        Usuario u = (Usuario) session.getAttribute("usuario");
        String accion = req.getParameter("accion");
        String alumnoIdStr = req.getParameter("alumnoId");

        try {
            if ("revertir".equals(accion)) {
                if (u == null || !"ADMIN".equals(u.getRol())) {
                    session.setAttribute("error", "⛔ Solo el Administrador puede revertir pagos.");
                } else {
                    int pagoId = Integer.parseInt(req.getParameter("pagoId"));
                    // 🚨 CAPTURAMOS EL MOTIVO
                    String motivo = req.getParameter("motivo");
                    if (motivo == null || motivo.trim().isEmpty()) motivo = "No especificado";

                    Pago p = pagoFacade.obtenerPagoPorId(pagoId);
                    Alumno alumno = matFacade.buscarAlumno(p.getAlumnoId());

                    if (pagoFacade.revertirPago(pagoId, motivo)) {
                        session.setAttribute("msg", "🔄 Pago revertido a PENDIENTE correctamente.");
                        
                        Map<String, Object> params = new HashMap<>();
                        params.put("NOMBRE_ALUMNO", alumno.getNombres() + " " + alumno.getApellidos());
                        params.put("DNI", alumno.getDni());
                        params.put("MES", obtenerNombreMes(p.getMes()));
                        params.put("MONTO", p.getMonto().toString());
                        params.put("ESTADO", "ANULADO");
                        params.put("ES_ANULADO", true);
                        params.put("MOTIVO", motivo); // 🚨 PASAMOS EL MOTIVO AL PDF

                        String archivoPdf = ReporteUtil.generarPDFEnDisco("comprobante_pago.jrxml", params);
                        
                        session.setAttribute("comprobante_estado", "ANULADO");
                        session.setAttribute("comprobante_mes", p.getMes());
                        session.setAttribute("comprobante_monto", p.getMonto());
                        session.setAttribute("comprobante_alumno", alumno);
                        session.setAttribute("comprobante_pdf", archivoPdf);
                        session.setAttribute("comprobante_motivo", motivo); // 🚨 PASAMOS EL MOTIVO AL JSP
                    } else {
                        session.setAttribute("error", "❌ Error al revertir el pago.");
                    }
                }
            } else {
                int calendarioId = Integer.parseInt(req.getParameter("calendarioId"));
                int alumnoId = Integer.parseInt(alumnoIdStr);
                int mesQueIntentaPagar = Integer.parseInt(req.getParameter("mes"));
                BigDecimal monto = new BigDecimal(req.getParameter("monto"));

                int mesObligatorio = pagoFacade.obtenerMesMasAntiguoPendiente(alumnoId);
                
                if (mesQueIntentaPagar != mesObligatorio && mesObligatorio != 0) {
                    session.setAttribute("error", "❌ Error: No puede adelantar pagos. Debe pagar primero el mes más antiguo.");
                } else {
                    boolean ok = pagoFacade.registrarPago(calendarioId, alumnoId, monto, u.getId());
                    if (ok) {
                        Alumno alumno = matFacade.buscarAlumno(alumnoId);
                        session.setAttribute("msg", "✅ Pago registrado correctamente.");
                        
                        Map<String, Object> params = new HashMap<>();
                        params.put("NOMBRE_ALUMNO", alumno.getNombres() + " " + alumno.getApellidos());
                        params.put("DNI", alumno.getDni());
                        params.put("MES", obtenerNombreMes(mesQueIntentaPagar));
                        params.put("MONTO", monto.toString());
                        params.put("ESTADO", "PAGADO");
                        params.put("ES_ANULADO", false);
                        params.put("MOTIVO", ""); // Sin motivo

                        String archivoPdf = ReporteUtil.generarPDFEnDisco("comprobante_pago.jrxml", params);
                        
                        session.setAttribute("comprobante_estado", "PAGADO");
                        session.setAttribute("comprobante_mes", mesQueIntentaPagar);
                        session.setAttribute("comprobante_monto", monto);
                        session.setAttribute("comprobante_alumno", alumno);
                        session.setAttribute("comprobante_pdf", archivoPdf);
                    } else {
                        session.setAttribute("error", "❌ Error al registrar pago.");
                    }
                }
            }
        } catch (Exception e) {
            session.setAttribute("error", "❌ Error interno: " + e.getMessage());
            e.printStackTrace();
        }
        resp.sendRedirect(req.getContextPath() + "/PagoServlet?alumnoId=" + alumnoIdStr);
    }

    private String obtenerNombreMes(int mes) {
        String[] meses = {"", "Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio", "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"};
        return (mes >= 1 && mes <= 12) ? meses[mes] : String.valueOf(mes);
    }
}