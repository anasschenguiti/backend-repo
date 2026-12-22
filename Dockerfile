FROM maven:3.9.6-eclipse-temurin-8 AS build
WORKDIR /app
COPY maven/pom.xml .
RUN mvn -B dependency:go-offline
COPY maven/src ./src
RUN mvn -B clean package -DskipTests

FROM eclipse-temurin:8-jre
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
RUN useradd -ms /bin/bash appuser
USER appuser
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
