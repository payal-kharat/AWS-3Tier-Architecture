# Step 2: Launch EC2 Instances

Launch three EC2 instances.

## 1. Jump Server (Bastion Host)

| Property | Value |
|----------|-------|
| Subnet | Public |
| Public IP | Yes |
| Purpose | SSH & Reverse Proxy |

Install Nginx

```bash
sudo yum install nginx -y
sudo systemctl start nginx
sudo systemctl enable nginx
```

---

## 2. Application Server

| Property | Value |
|----------|-------|
| Subnet | Private |
| Public IP | No |

Copy the PEM key to the Jump Server.

SSH from Jump Server to Application Server.

```bash
scp -i key.pem key.pem ec2-user@JumpServer:~
```

```bash
ssh -i key.pem ec2-user@Application-Private-IP
```

---

## 3. Database Server

| Property | Value |
|----------|-------|
| Subnet | Private |
| Public IP | No |

SSH into DB Server from the Jump Server.

---

## Result

✔ Three EC2 instances launched successfully.

✔ Private servers accessible only through the Jump Server.