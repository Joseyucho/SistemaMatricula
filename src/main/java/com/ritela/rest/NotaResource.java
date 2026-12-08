package com.ritela.rest;

import com.ritela.rest.dto.NotaRequest;
// import com.ritela.dao.PagoDAO;
// import com.ritela.dao.NotaDAO;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;

@Path("/notas")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class NotaResource {

    // private PagoDAO pagoDAO = new PagoDAO();
    // private NotaDAO notaDAO = new NotaDAO();

    @POST
    public Response registrarNota(NotaRequest request) {
        // 1. VALIDACIÓN DE NEGOCIO: ¿El alumno tiene deudas?
        // AJUSTAR AQUÍ: Reemplaza esta simulación con tu consulta SQL real
        // boolean tieneDeuda = pagoDAO.tieneDeudaPendiente(request.getIdAlumno());
        
        boolean tieneDeuda = true; // Simulamos que tiene deuda para probar el bloqueo

        if (tieneDeuda) {
            // Retornamos un código 403 (Forbidden) con el mensaje que se ve en tu sistema
            return Response.status(Response.Status.FORBIDDEN)
                           .entity("{\"error\": \"Bloqueado por deuda pendiente. No se puede registrar la nota.\"}")
                           .build();
        }

        // 2. SI NO HAY DEUDA, REGISTRAMOS LA NOTA
        try {
            // AJUSTAR AQUÍ: Llama a tu DAO para insertar la nota
            // notaDAO.insertar(request.getIdAlumno(), request.getIdCurso(), request.getIdBimestre(), request.getNota());
            
            return Response.status(Response.Status.CREATED)
                           .entity("{\"mensaje\": \"Nota registrada correctamente\"}")
                           .build();
        } catch (Exception e) {
            return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
                           .entity("{\"error\": \"Error al guardar la nota: " + e.getMessage() + "\"}")
                           .build();
        }
    }
}