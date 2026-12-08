package com.ritela.rest;

// import com.ritela.dao.CursoDAO;
// import com.ritela.modelo.Curso;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import java.util.List;

@Path("/cursos")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class CursoResource {

    // private CursoDAO cursoDAO = new CursoDAO(); // AJUSTAR AQUÍ

    @GET
    public Response listarCursos(@QueryParam("nivel") String nivel, @QueryParam("grado") String grado) {
        // AJUSTAR AQUÍ: Llama a tu DAO
        // List<Curso> cursos = cursoDAO.listarPorNivelYGrado(nivel, grado);
        // return Response.ok(cursos).build();
        
        return Response.ok("[{\"id\":1, \"nombre\":\"Matemática\", \"nivel\":\"PRIMARIA\", \"grado\":\"1\"}]").build(); // Simulado
    }

    @POST
    public Response crearCurso(String cursoJson) {
        // AJUSTAR AQUÍ: Convertir JSON a objeto Curso y guardar con tu DAO
        // Curso curso = new Gson().fromJson(cursoJson, Curso.class);
        // cursoDAO.insertar(curso);
        
        return Response.status(Response.Status.CREATED)
                       .entity("{\"mensaje\": \"Curso creado exitosamente\"}")
                       .build();
    }
}