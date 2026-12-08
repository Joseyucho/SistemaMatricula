package com.ritela.rest;

// import com.ritela.dao.PagoDAO;
// import com.ritela.modelo.Pago;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import java.util.List;

@Path("/pagos")
@Produces(MediaType.APPLICATION_JSON)
public class PagoResource {

    // private PagoDAO pagoDAO = new PagoDAO(); // AJUSTAR AQUÍ

    @GET
    @Path("/alumno/{idAlumno}")
    public Response obtenerEstadoCuenta(@PathParam("idAlumno") int idAlumno) {
        // AJUSTAR AQUÍ
        // List<Pago> pagos = pagoDAO.listarPorAlumno(idAlumno);
        // return Response.ok(pagos).build();
        
        return Response.ok("[{\"concepto\":\"MENSUALIDAD\", \"mes\":\"Marzo\", \"monto\":250, \"estado\":\"PAGADO\"}]").build(); // Simulado
    }
}