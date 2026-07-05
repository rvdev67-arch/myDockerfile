FROM tomcat:9.0-jdk11-openjdk
LABEL maintainer="uffizio@example.com"
LABEL version="1.0"
LABEL description="Login Web Application"
RUN rm -rf /usr/local/tomcat/webapps/*
COPY target/LoginWebApp.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 5151
ENV CATALINA_OPTS="-Xms256m -Xmx1024m -XX:MetaspaceSize=128m"
CMD ["catalina.sh", "run"]
