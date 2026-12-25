FROM amazoncorretto:25-alpine-jdk

WORKDIR /usr/app

EXPOSE 8080

COPY ./target/java-maven-app-*.jar /usr/app/

ENTRYPOINT ["java", "-jar", "java-maven-app-1.0-SNAPSHOT.jar"]
