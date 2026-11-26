#!/bin/bash
apt-get update -y
apt-get install -y nginx

systemctl enable nginx
systemctl start nginx

cat > /var/www/html/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head>
<title>Project 16 - HTTPS</title>
<style>
body {
    font-family: Arial;
    text-align: center;
    margin-top: 100px;
    background: #f2f6fc;
}
h1 { color: #1565c0; }
</style>
</head>
<body>
<h1>Project 16 - HTTPS Implementation</h1>
<h2>Welcome!</h2>
<p>Application hosted on AWS EC2 using Nginx.</p>
<p>HTTPS enabled through AWS Application Load Balancer.</p>
</body>
</html>
HTML
