package pe.com.bs.msquarkus.api;

import io.quarkus.test.junit.QuarkusTest;
import org.junit.jupiter.api.Test;

import static io.restassured.RestAssured.given;
import static org.hamcrest.Matchers.is;

@QuarkusTest
class GreetingResourceTest {

    @Test
    void shouldReturnGreeting() {
        given()
            .when().get("/api/v1/hello")
            .then()
                .statusCode(200)
                .body("message", is("Hola, Quarkus está funcionando"))
                .body("service", is("bs-ms-quarkus"));
    }
}
