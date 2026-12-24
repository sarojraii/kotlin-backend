# Stage 1: Build the JAR file using Gradle
FROM eclipse-temurin:21-jdk AS build
WORKDIR /app
COPY . .
RUN chmod +x ./gradlew && sed -i 's/\r$//' ./gradlew
ENV GRADLE_OPTS="-Dorg.gradle.jvmargs='-Xmx384m -XX:MaxMetaspaceSize=128m'"
RUN ./gradlew build -x test --no-daemon

# Stage 2: Lightweight runtime image (Uses < 100MB RAM)
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/build/libs/*.jar app.jar
EXPOSE 8080
CMD ["java", "-Xmx256m", "-jar", "app.jar"]
