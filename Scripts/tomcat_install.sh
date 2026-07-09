#!/bin/bash

# Install Java
sudo yum install java -y

# Go to /opt
cd /opt

# Download Tomcat
sudo curl -O https://downloads.apache.org/tomcat/tomcat-9/v9.0.118/bin/apache-tomcat-9.0.118.tar.gz

# Extract
sudo tar -xvzf apache-tomcat-9.0.118.tar.gz

# Give execute permission
cd apache-tomcat-9.0.118/bin

chmod +x catalina.sh

# Start Tomcat
./catalina.sh start

# Deploy Student WAR

cd ../webapps

sudo curl -O https://s3-us-west-2.amazonaws.com/studentapi-cit/student.war

echo "Tomcat Installed Successfully"



chmod +x install_tomcat.sh

./install_tomcat.sh