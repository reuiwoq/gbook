FROM maven:3.9.11-amazoncorretto-21-debian AS builder

WORKDIR /usr/src/app
COPY pom.xml .
RUN mvn -B dependency:go-offline

COPY . .
RUN mvn package -DskipTests

FROM amazoncorretto:21.0.8

WORKDIR /app
COPY --from=builder /usr/src/app/target/guest-book-0.0.1-SNAPSHOT.jar .

ENTRYPOINT ["java", "-jar", "/app/guest-book-0.0.1-SNAPSHOT.jar"]