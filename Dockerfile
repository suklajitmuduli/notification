FROM openjdk:17-jdk-slim

ENV env_profile=default

RUN mkdir -p /app

ENV env_profile=default

COPY ./target/* /app/
# COPY ./target/tripplanner-*.jar /app/app.jar
COPY ./target/java-communication-api-0.0.1-SNAPSHOT.jar /app/app.jar


# ENTRYPOINT ["java","-jar","/app/app.jar"]

EXPOSE 8080

CMD if [ "$env_profile" = "default" ]; then \
    java -jar /app/app.jar ; \
    else \
    java -jar /app/app.jar --spring.profiles.active=${env_profile} ; \
    fi
