# Step 5: Install Java, Tomcat and Deploy Application

## Install Java

```bash
sudo yum install java -y
```

---

## Download Apache Tomcat

```bash
curl -O https://downloads.apache.org/tomcat/tomcat-9/v9.0.118/bin/apache-tomcat-9.0.118.tar.gz
```

Extract

```bash
cd /opt

sudo tar -xvzf apache-tomcat-9.0.118.tar.gz
```

Go to

```bash
cd /opt/apache-tomcat-9.0.118/bin
```

Give permission

```bash
chmod +x catalina.sh
```

Start Tomcat

```bash
./catalina.sh start
```

---

## Deploy Student Application

```bash
cd /opt/apache-tomcat-9.0.118/webapps
```

Download

```bash
curl -O https://s3-us-west-2.amazonaws.com/studentapi-cit/student.war
```

Restart Tomcat

```bash
./catalina.sh stop

./catalina.sh start
```

---

## Configure Database Connectivity

Go to

```bash
cd /opt/apache-tomcat-9.0.118/lib
```

Download MySQL Connector

```bash
curl -O https://s3-us-west-2.amazonaws.com/studentapi-cit/mysql-connector.jar
```

Edit

```bash
cd ../conf

vi context.xml
```

Add

```xml
<Resource
name="jdbc/TestDB"
auth="Container"
type="javax.sql.DataSource"
maxTotal="500"
maxIdle="30"
maxWaitMillis="1000"
username="YOUR_RDS_USERNAME"
password="YOUR_RDS_PASSWORD"
driverClassName="com.mysql.jdbc.Driver"
url="jdbc:mysql://YOUR_RDS_ENDPOINT:3306/studentapp?useUnicode=yes&amp;characterEncoding=utf8"/>
```

Restart Tomcat

```bash
./catalina.sh stop

./catalina.sh start
```

---

## Verify Application

Open

```
http://JumpServer-Public-IP/student
```

If everything is configured correctly, the Student Management Application will load successfully.

## Result

✔ Java Installed

✔ Tomcat Installed

✔ WAR File Deployed

✔ Database Connected

✔ Student Application Running