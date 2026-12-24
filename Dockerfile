FROM eclipse-temurin:21-jdk
WORKDIR /app
COPY . .
RUN chmod +x ./gradlew && sed -i 's/\r$//' ./gradlew
RUN ./gradlew build --no-daemon -x test
EXPOSE 8080
CMD ["./gradlew", "run"]
