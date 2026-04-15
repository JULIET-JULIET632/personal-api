cp hng-devops-key.pem ~/hng-devops-key.pem
sudo apt update && sudo apt upgrade -y
sudo adduser hngdevops
sudo usermod -aG sudo hngdevops
groups hngdevops
sudo mkdir -p /home/hngdevops/.ssh
sudo cp ~/.ssh/authorized_keys /home/hngdevops/.ssh/authorized_keys
sudo chown -R hngdevops:hngdevops /home/hngdevops/.ssh
sudo chmod 700 /home/hngdevops/.ssh
sudo chmod 600 /home/hngdevops/.ssh/authorized_keys
sudo nano /etc/ssh/sshd_config
sudo systemctl restart sshd
sudo systemctl restart ssh
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw enable
sudo ufw status verbose
sudo apt install nginx -y
sudo systemctl enable nginx
sudo systemctl start nginx
sudo systemctl status nginx
sudo nano /var/www/html/index.html
sudo nano /etc/nginx/sites-available/default
sudo nginx -t
sudo systemctl reload nginx
curl http://localhost/
cat /etc/nginx/sites-available/default
ls /etc/nginx/sites-enabled/
cat /var/www/html/index.html
sudo systemctl stop nginx
sudo systemctl start nginx
curl http://localhost/
ls /var/www/html/
sudo rm /var/www/html/index.nginx-debian.html
sudo systemctl restart nginx
curl http://localhost/
sudo nginx -T | grep root
sudo nginx -T
sudo cat /etc/nginx/sites-enabled/default
ls -la /var/www/html/
curl -v http://localhost/
find / -name "index.nginx-debian.html" 2>/dev/null
find / -name "*.html" -path "*/nginx/*" 2>/dev/null
sudo cp /var/www/html/index.html /usr/share/nginx/html/index.html
curl http://localhost/
curl http://localhost/api
ping uchean-hng.duckdns.org
sudo apt install certbot python3-certbot-nginx -y
sudo certbot --nginx -d uchean-hng.duckdns.org
curl -I http://uchean-hng.duckdns.org
sudo certbot --nginx -d uchean-hng.duckdns.org
sudo netstat -tlnp | grep :80
sudo ss -tlnp | grep :80
curl -I http://52.90.120.115
sudo ufw status verbose
curl -v http://127.0.0.1:80
sudo nginx -t
sudo systemctl restart nginx
curl -I http://54.173.177.121
sudo certbot --nginx -d uchean-hng.duckdns.org
sudo nano /etc/nginx/sites-available/default
sudo nginx -t
sudo systemctl reload nginx
sudo certbot install --cert-name uchean-hng.duckdns.org
sudo nginx -t
sudo systemctl reload nginx
curl -I http://uchean-hng.duckdns.org
curl -I https://uchean-hng.duckdns.org
curl https://uchean-hng.duckdns.org/api
id hngdevops
sudo grep "PermitRootLogin" /etc/ssh/sshd_config
sudo grep "PasswordAuthentication" /etc/ssh/sshd_config
sudo ufw status verbose
sudo systemctl status nginx | grep Active
sudo nano /etc/nginx/sites-available/default
sudo nano /var/www/html/index.html
sudo cp /var/www/html/index.html /usr/share/nginx/html/index.html
sudo mkdir -p /home/hngdevops/.ssh
sudo cp ~/.ssh/authorized_keys /home/hngdevops/.ssh/
sudo chown -R hngdevops:hngdevops /home/hngdevops/.ssh
sudo chmod 700 /home/hngdevops/.ssh
sudo chmod 600 /home/hngdevops/.ssh/authorized_keys
sudo systemctl reload nginx
sudo ls -la /home/hngdevops/.ssh/
curl https://uchean-hng.duckdns.org/
curl https://uchean-hng.duckdns.org/api
curl https://uchean-hng.duckdns.org/api
sudo nano /etc/nginx/sites-available/default
sudo nano /var/www/html/index.html
sudo cp /var/www/html/index.html /usr/share/nginx/html/index.html
sudo systemctl reload nginx
curl https://uchean-hng.duckdns.org/api
sudo nano /etc/ssh/sshd_config
sudo systemctl restart ssh
sudo passwd hngdevops
sudo nano /etc/nginx/sites-available/default
sudo nano /var/www/html/index.html
sudo cp /var/www/html/index.html /usr/share/nginx/html/index.html
sudo systemctl reload nginx
curl https://uchean-hng.duckdns.org/api
curl https://uchean-hng.duckdns.org/
sudo grep "PasswordAuthentication" /etc/ssh/sshd_config
sudo grep -r "PasswordAuthentication" /etc/ssh/sshd_config.d/
sudo nano /etc/ssh/sshd_config.d/60-cloudimg-settings.conf
[200~sudo systemctl restart ssh~
sudo systemctl restart ssh
adduser hngdevops
sudo adduser hngdevops
sudo usermod -aG sudo hngdevops
sudo su su - hngdevops
sudo su - hngdevops
sudo systemctl daemon-reload
sudo systemctl restart ssh
curl https://uchean-hng.duckdns.org/api
sudo tee /etc/nginx/sites-available/default > /dev/null << 'EOF'
server {
    listen 80;
    listen [::]:80;
    server_name uchean-hng.duckdns.org;
    return 301 https://$host$request_uri;
}

server {
    listen 443 ssl;
    listen [::]:443 ssl;
    server_name uchean-hng.duckdns.org;

    ssl_certificate /etc/letsencrypt/live/uchean-hng.duckdns.org/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/uchean-hng.duckdns.org/privkey.pem;
    include /etc/letsencrypt/options-ssl-nginx.conf;
    ssl_dhparam /etc/letsencrypt/ssl-dhparams.pem;

    location = / {
        root /var/www/html;
        index index.html;
        try_files $uri $uri/ =404;
    }

    location = /api {
        default_type application/json;
        return 200 '{"message":"HNGI14 Stage 0","track":"DevOps","username":"Uchean Juliet"}';
    }
}
EOF

sudo tee /etc/nginx/sites-available/default > /dev/null << 'EOF'
server {
    listen 80;
    listen [::]:80;
    server_name uchean-hng.duckdns.org;
    return 301 https://$host$request_uri;
}

server {
    listen 443 ssl;
    listen [::]:443 ssl;
    server_name uchean-hng.duckdns.org;

    ssl_certificate /etc/letsencrypt/live/uchean-hng.duckdns.org/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/uchean-hng.duckdns.org/privkey.pem;
    include /etc/letsencrypt/options-ssl-nginx.conf;
    ssl_dhparam /etc/letsencrypt/ssl-dhparams.pem;

    location = / {
        root /var/www/html;
        index index.html;
        try_files $uri $uri/ =404;
    }

    location = /api {
        default_type application/json;
        return 200 '{"message":"HNGI14 Stage 0","track":"DevOps","username":"Uchean Juliet"}';
    }
}
EOF

sudo nginx -t
sudo systemctl reload nginx
curl https://uchean-hng.duckdns.org/api
