# Etapa 1: Compilación del proyecto con Maven
FROM maven:3.9-eclipse-temurin-17 AS builder

# Establecer el directorio de trabajo
WORKDIR /app

# Copiar el pom.xml y descargar dependencias para aprovechar el cache de Docker
COPY pom.xml .
RUN mvn dependency:go-offline

# Copiar el resto del código fuente y compilar el proyecto
COPY src ./src
RUN mvn package -DskipTests

# Etapa 2: Imagen final de ejecución
FROM eclipse-temurin:17-jre

# Establecer el directorio de trabajo
WORKDIR /app

# Copiar el JAR compilado desde la etapa 'builder'
COPY --from=builder /app/target/*.jar app.jar

# Exponer el puerto en el que corre el servicio
EXPOSE 8081

# Comando para ejecutar la aplicación
ENTRYPOINT ["java", "-jar", "app.jar"]
