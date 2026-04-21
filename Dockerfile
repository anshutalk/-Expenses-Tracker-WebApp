# Stage 1 - Build
FROM maven:3.8.3-openjdk-17 AS builder

WORKDIR /app
COPY . .

RUN mvn clean install -DskipTests=true

# Stage 2 - Run
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

COPY --from=builder /app/target/*.jar expenseapp.jar

CMD ["java", "-jar", "expenseapp.jar"]
