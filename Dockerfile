# Stage 1: Fast build using installed Java 21 (No 135MB JDK download)
FROM eclipse-temurin:21-jdk AS build
WORKDIR /app
COPY . .
RUN chmod +x ./gradlew && sed -i 's/\r$//' ./gradlew
ENV GRADLE_OPTS="-Dorg.gradle.jvmargs='-Xmx384m' -Dorg.gradle.java.installations.auto-download=false"
RUN ./gradlew build --no-daemon -x test

# Stage 2: Minimal runtime image (< 100MB RAM)
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/build/libs/*.jar /app/app.jar
EXPOSE 8080
CMD ["java", "-Xmx256m", "-jar", "/app/app.jar"]
