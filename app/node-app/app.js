const express = require('express');
const mysql = require('mysql2');

const app = express();
const port = 3000;

// POOL (clave)
const db = mysql.createPool({
  host: "${db_endpoint}",
  user: "${db_user}",
  password: "${db_password}",
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0
});

// Test conexión
db.getConnection((err, connection) => {
  if (err) {
    console.error('Error DB:', err);
  } else {
    console.log('Conectado a RDS 🚀');
    connection.release();
  }
});

// Ruta base
app.get('/', (req, res) => {
  res.send('API funcionando 🚀');
});

// Ruta DB
app.get('/users', (req, res) => {
  db.query('SHOW DATABASES;', (err, results) => {
    if (err) {
      console.error(err);
      return res.send('Error DB');
    }
    res.json(results);
  });
});

app.listen(port, () => {
  console.log('App running on port 3000');
});