const mysql = require('mysql2/promise');
require('dotenv').config();

const pool = mysql.createPool({
    host:process.env.DB_HOST || 'localhost',
    user:process.env.DB_USER || 'user',
    password:process.env.DB_PASSWORD || 'root',
    port:process.env.DB_PORT || 'testdb',
    database:process.env.DB_DATABASE || 'Database',
    waitForConnections:true,
    connectionLimit:10,
    queueLimit:0
});

module.expotds = pool;