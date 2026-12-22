FROM amazoncorretto:25-alpine-jdk

WORKDIR /usr/app

EXPOSE 8080

COPY ./target/java-maven-app-*.jar /usr/app/

CMD java -jar java-maven-app-*.jar