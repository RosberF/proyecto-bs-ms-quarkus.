package pe.com.bs.msquarkus.api;

import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;

@Path("/api/v1/hello")
@Produces(MediaType.APPLICATION_JSON)
public class GreetingResource {
    @GET
    public GreetingResponse hello() {
        String palabra;
        return new GreetingResponse("Hola, Quarkus está funcionando", "bs-ms-quarkus");
    }

    public record GreetingResponse(String message, String service) {
    }
}
