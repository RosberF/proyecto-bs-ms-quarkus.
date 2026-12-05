# BS MS Quarkus

Microservicio REST de ejemplo construido con **Java 21**, **Quarkus 3.40.2** y **Maven**. Incluye un contrato OpenAPI, pruebas automatizadas, contenedor Docker y pipeline de integración continua.

## Requisitos

- JDK 21
- Apache Maven 3.9+
- Docker (opcional)

## Ejecutar en desarrollo

```bash
mvn quarkus:dev
```

La aplicación estará disponible en `http://localhost:8080`.

## Endpoint

| Método | Ruta | Descripción |
|---|---|---|
| GET | `/api/v1/hello` | Devuelve un mensaje de verificación |

Ejemplo de respuesta:

```json
{
  "message": "Hola, Quarkus está funcionando",
  "service": "bs-ms-quarkus"
}
```

## OpenAPI y Swagger UI

- OpenAPI: `http://localhost:8080/q/openapi`
- Swagger UI: `http://localhost:8080/q/swagger-ui`
- Contrato fuente: `src/main/resources/META-INF/openapi.yaml`

## Pruebas y empaquetado

```bash
mvn verify
mvn package
```

## Docker

Construir la imagen:

```bash
docker build -t bs-ms-quarkus:1.0.0 .
```

Ejecutar el contenedor:

```bash
docker run --rm -p 8080:8080 bs-ms-quarkus:1.0.0
```

## Integración continua

El workflow de GitHub Actions ejecuta `mvn verify` con Java 21 en cada push o pull request dirigido a `main`.

## Estructura inicial

```text
src/
├── main/
│   ├── java/pe/com/bs/msquarkus/api/
│   │   └── GreetingResource.java
│   └── resources/
│       ├── META-INF/openapi.yaml
│       └── application.properties
└── test/
    └── java/pe/com/bs/msquarkus/api/
        └── GreetingResourceTest.java
.github/workflows/ci.yml
Dockerfile
pom.xml
```

> Esta es una base funcional y deliberadamente pequeña. La persistencia, seguridad, mensajería y reglas de negocio se incorporarán cuando definamos el dominio del microservicio.
