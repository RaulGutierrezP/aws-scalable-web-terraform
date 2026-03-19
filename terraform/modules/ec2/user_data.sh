#!/bin/bash
set -ex

yum update -y

# Node 16
curl -sL https://rpm.nodesource.com/setup_16.x | bash -
yum install -y nodejs

mkdir -p /app
cd /app

cat <<EOF > app.js
const express = require('express');
const mysql = require('mysql2');

const app = express();
const port = 3000;

// DB config
const db = mysql.createConnection({
  host: "${db_endpoint}".split(':')[0],
  user: "${db_user}",
  password: "${db_password}",
  port: 3306
});

db.connect(err => {
  if (err) {
    console.error('DB ERROR:', err);
  } else {
    console.log('DB OK 🚀');
  }
});

// Health check (IMPORTANTE para ALB)
app.get('/health', (req, res) => {
  res.send('OK');
});

// Root
app.get('/', (req, res) => {
  res.send('API funcionando 🚀');
});

// DB endpoint
app.get('/users', (req, res) => {
  db.query('SHOW DATABASES;', (err, results) => {
    if (err) {
      console.error(err);
      return res.send(err.message);
    }
    res.json(results);
  });
});

app.listen(port, '0.0.0.0', () => {
  console.log('App running');
});
EOF

cat <<EOF > package.json
{
  "name": "app",
  "version": "1.0.0",
  "dependencies": {
    "express": "^4.18.2",
    "mysql2": "^3.6.0"
  }
}
EOF

npm install

nohup node app.js > app.log 2>&1 &