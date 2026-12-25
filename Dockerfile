FROM tomcat:9-jdk21

RUN rm -rf /usr/local/tomcat/webapps/*

COPY target/myweb-8.7.7.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
~                                                                                                                                                                                                                  
~                                                                                                                                                                                                                  
~                                       







# # FROM tomcat:8.0.20-jre8
# # COPY tomcat-users.xml /usr/local/tomcat/conf
# # COPY target/*.war /usr/local/tomcat/webapps/myweb.war




# FROM amazonlinux:2023

# # Install Java 21 and utilities
# RUN dnf install -y java-21-amazon-corretto-devel wget tar gzip \
#     && dnf clean all

# # Configure Java and Tomcat
# ENV JAVA_HOME=/usr/lib/jvm/java-21-amazon-corretto
# ENV CATALINA_HOME=/opt/tomcat
# ENV PATH=${JAVA_HOME}/bin:${CATALINA_HOME}/bin:$PATH

# # Install Tomcat 9
# RUN wget -q https://archive.apache.org/dist/tomcat/tomcat-9/v9.0.100/bin/apache-tomcat-9.0.100.tar.gz \
#     && mkdir -p /opt/tomcat \
#     && tar -xzf apache-tomcat-9.0.100.tar.gz -C /opt/tomcat --strip-components=1 \
#     && rm apache-tomcat-9.0.100.tar.gz

# # Configure Tomcat Manager credentials
# RUN sed -i '/<\/tomcat-users>/i\
# <role rolename="manager-gui"/>\
# <user username="admin" password="admin123" roles="manager-gui"/>' \
# /opt/tomcat/conf/tomcat-users.xml

# # Deploy Java WAR
# COPY target/myweb-8.7.7.war /opt/tomcat/webapps/ROOT.war

# EXPOSE 8080

# CMD ["catalina.sh", "run"]

# EXPOSE 8082

# # Start Tomcat
# CMD ["catalina.sh", "run"]
