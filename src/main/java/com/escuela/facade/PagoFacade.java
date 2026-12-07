package com.escuela.facade;

import com.escuela.dao.PagoDAO;
import com.escuela.modelo.Pago;
import java.math.BigDecimal;
import java.util.List;

public class PagoFacade {
    private final PagoDAO dao = new PagoDAO();

    public boolean registrarPago(int calendarioId, int alumnoId, BigDecimal monto, int usuarioId) {
        return dao.registrarPago(calendarioId, alumnoId, monto, usuarioId);
    }

    // 🚨 AHORA RECIBE EL MOTIVO
    public boolean revertirPago(int pagoId, String motivo) {
        return dao.revertirPago(pagoId, motivo);
    }
    
    public List<Pago> estadoCuenta(int alumnoId) { return dao.listarPorAlumno(alumnoId); }
    public Pago obtenerPagoPorId(int pagoId) { return dao.obtenerPagoPorId(pagoId); }
    public void generarCuotasAutomaticas(int alumnoId, int anio, BigDecimal monto) { dao.generarMensualidades(alumnoId, anio, monto); }
    public int obtenerMesMasAntiguoPendiente(int alumnoId) { return dao.obtenerMesMasAntiguoPendiente(alumnoId); }
}