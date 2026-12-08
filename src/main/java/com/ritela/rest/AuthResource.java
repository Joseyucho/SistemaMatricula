package com.ritela.rest;

import com.ritela.rest.dto.LoginRequest;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
// import com.ritela.dao.UsuarioDAO; // Descomenta tu DAO

@Path("/auth")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class AuthResource {

    @POST
    @Path("/login")
    public Response login(LoginRequest request) {
        // AJUSTAR AQUÍ: Usa tu DAO real para validar el usuario
        // UsuarioDAO usuarioDAO = new UsuarioDAO();
        // boolean esValido = usuarioDAO.validarCredenciales(request.getUsuario(), request.getPassword());
        
        // Simulación para el ejemplo:
        boolean esValido = request.getUsuario().equals("admin") && request.getPassword().equals("admin123");

        if (esValido) {
            // En un sistema real, aquí devolverías un Token JWT
            return Response.ok("{\"mensaje\": \"Login exitoso\", \"rol\": \"ADMIN\"}").build();
        } else {
            return Response.status(Response.Status.UNAUTHORIZED)
                           .entity("{\"error\": \"Credenciales incorrectas\"}")
                           .build();
        }
    }
}