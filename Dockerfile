FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /workspace
COPY pom.xml .
COPY src ./src

# Build the Quarkus fast-jar layout and fail early if it was not generated.
RUN mvn -B -ntp clean package -DskipTests \
    && test -f target/quarkus-app/quarkus-run.jar \
    && echo "Quarkus fast-jar package generated successfully."

FROM eclipse-temurin:21-jre
WORKDIR /work

# Copy the complete fast-jar layout to preserve all runtime directories.
COPY --from=build /workspace/target/quarkus-app/ ./

# Run the application with an unprivileged user.
RUN groupadd --system quarkus \
    && useradd --system --gid quarkus --home-dir /work --no-create-home --shell /usr/sbin/nologin quarkus \
    && chown -R quarkus:quarkus /work

USER quarkus

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "quarkus-run.jar"]
