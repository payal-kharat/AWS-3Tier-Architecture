# Step 4: Configure Nginx Reverse Proxy

Instead of exposing the Application Server publicly, Nginx is configured on the Jump Server.

Edit

```bash
sudo vi /etc/nginx/conf.d/app.conf
```

Paste

```nginx
server {

listen 80;

server_name _;

location / {

proxy_pass http://<APP_PRIVATE_IP>:8080;

proxy_set_header Host $host;

proxy_set_header X-Real-IP $remote_addr;

proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;

}

}
```

Replace

```
<APP_PRIVATE_IP>
```

with the Private IP of the Application Server.

Restart Nginx

```bash
sudo systemctl restart nginx
```

Access

```
http://JumpServer-Public-IP/student
```

The request flow becomes

```
Browser

↓

Jump Server (Nginx)

↓

Application Server (Tomcat)

↓

Amazon RDS
```

## Result

✔ Reverse Proxy configured successfully.