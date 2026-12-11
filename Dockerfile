# Spring Boot 3 needs Java 17+ and Jakarta EE (Tomcat 10.1+).
# Tomcat 8.5 / Java 8 cannot start this WAR.
FROM tomcat:10.1-jdk17-temurin

# Remove the sample apps, then deploy our WAR as ROOT so the app is served at "/"
RUN rm -rf /usr/local/tomcat/webapps/*
COPY target/login-app.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
