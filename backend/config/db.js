const mysql = require("mysql2")

const pool = mysql.createPool (
{
    host: 'localhost',
    user: 'root',
    paswort: '',
    port: 3306,
    database: "registro"
}

)
module.exports = pool.promise()