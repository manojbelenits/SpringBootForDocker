FROM maven:latest As build

WORKDIR /usr/app

COPY C:\Users\Belen ITS\Documents\SpringBoot\SpringBootForDocker

RUN mvn clean package -DskipTests

FROM eclipse-temurin:17-jdk

LABEL maintainer="Manoj M"

WORKDIR /usr/app/

COPY target/SpringBootForDocker-0.0.1-SNAPSHOT.jar  SpringBootForDocker.jar

ENTRYPOINT ["java","-jar","SpringBootForDocker.jar"]
