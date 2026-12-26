FROM gradle:8.10.2-jdk17 AS build
WORKDIR /project
COPY build.gradle settings.gradle ./
COPY src src
RUN gradle --no-daemon bootJar
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /project/build/libs/*.jar app.jar
USER 10001
ENV SPRING_PROFILES_ACTIVE=demo
ENTRYPOINT ["java","-Xmx230m","-XX:ActiveProcessorCount=2","-jar","app.jar"]
