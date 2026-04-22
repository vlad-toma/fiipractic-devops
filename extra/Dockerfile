FROM gradle:6.9.4-jdk8 AS grad
WORKDIR /springboot
COPY springboot .
RUN chmod +x ./gradlew && ./gradlew build --no-daemon

FROM eclipse-temurin:8-alpine
RUN addgroup -S sgroup && adduser --disabled-password -S suser -G sgroup
USER suser
WORKDIR /app
COPY --from=grad /springboot/build/libs/spring-boot-FiiPractic-1.0.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java",  "-jar", "app.jar"]
