FROM tomcat:11.0-jdk21-temurin

# Supprimer les applications par défaut
RUN rm -rf /usr/local/tomcat/webapps/*

# Déployer l'application
COPY target/ci-webapp.war /usr/local/tomcat/webapps/ci-webapp.war

EXPOSE 8080

CMD ["catalina.sh", "run"]