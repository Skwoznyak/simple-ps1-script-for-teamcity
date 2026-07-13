# ===== ЭТАП 1: сборка приложения =====
FROM maven:3.9.9-eclipse-temurin-17 AS builder

WORKDIR /application

COPY pom.xml .
RUN mvn dependency:go-offline

COPY src ./src

RUN mvn clean package -DskipTests

RUN cp target/*.jar application.jar

# Разбираем JAR на слои новым способом
RUN java -Djarmode=tools \
    -jar application.jar \
    extract \
    --layers \
    --destination extracted


# ===== ЭТАП 2: запуск приложения =====
FROM eclipse-temurin:17-jre

WORKDIR /application

COPY --from=builder /application/extracted/dependencies/ ./
COPY --from=builder /application/extracted/spring-boot-loader/ ./
COPY --from=builder /application/extracted/snapshot-dependencies/ ./
COPY --from=builder /application/extracted/application/ ./

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "application.jar"]