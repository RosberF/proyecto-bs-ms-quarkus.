FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /workspace
COPY pom.xml .
COPY src ./src
RUN mvn -B package -DskipTests

FROM eclipse-temurin:21-jre
WORKDIR /work
COPY --from=build /workspace/target/quarkus-app/lib/ ./lib/
COPY --from=build /workspace/target/quarkus-app/*.jar ./
COPY --from=build /workspace/target/quarkus-app/app/ ./app/
COPY --from=build /workspace/target/quarkus-app/quarkus/ ./quarkus/

# Run the application with an unprivileged user.
RUN groupadd --system quarkus \
    && useradd --system --gid quarkus --home-dir /work --no-create-home --shell /usr/sbin/nologin quarkus \
    && chown -R quarkus:quarkus /work

USER quarkus

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "quarkus-run.jar"]
