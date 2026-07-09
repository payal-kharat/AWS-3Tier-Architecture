# Step 3: Configure Amazon RDS

Create a MySQL RDS instance.

## Database Configuration

| Property | Value |
|----------|-------|
| Engine | MySQL |
| VPC | Custom VPC |
| Subnet | Private DB Subnet |
| Public Access | Disabled |

---

## Security Group

Allow MySQL traffic only from the Database Server Security Group.

```
Port 3306
```

---

## Install MariaDB Client

SSH into Database Server.

```bash
sudo yum install mariadb105* -y

sudo systemctl start mariadb

sudo systemctl enable mariadb
```

---

## Connect to RDS

```bash
mysql -h <RDS-ENDPOINT> -u admin -p
```

---

## Create Database

```sql
CREATE DATABASE studentapp;

USE studentapp;
```

---

## Create Students Table

```sql
CREATE TABLE IF NOT EXISTS students(
student_id INT NOT NULL AUTO_INCREMENT,
student_name VARCHAR(100) NOT NULL,
student_addr VARCHAR(100) NOT NULL,
student_age VARCHAR(3) NOT NULL,
student_qual VARCHAR(20) NOT NULL,
student_percent VARCHAR(10) NOT NULL,
student_year_passed VARCHAR(10) NOT NULL,
PRIMARY KEY(student_id)
);
```

---

## Result

✔ Database Created

✔ Students Table Created