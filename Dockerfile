# Base image with Tomcat and Java 21
FROM tomcat:10.1-jdk21-temurin

# Maintainer information
LABEL maintainer="Yesosoft"
LABEL application="Calculator"

# Set working directory
WORKDIR /usr/local/tomcat

# Remove default web applications
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy Maven WAR artifact into Tomcat
COPY target/calculator-1.0-SNAPSHOT.war \
     /usr/local/tomcat/webapps/calculator.war

# Expose Tomcat port
EXPOSE 8080

# Start Tomcat server
CMD ["catalina.sh", "run"]
