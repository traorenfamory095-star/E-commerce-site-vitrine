require('dotenv').config()
const { Pool } = require('pg')

const pool = new Pool({
    host: process.env.DB_HOST,
    port: process.env.DB_PORT,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME
})

async function test() {
    const resultat = await pool.query('SELECT nom FROM produits')
    resultat.rows.forEach(produit => {
        console.log(produit.nom)
    });
}

test().catch(console.error)
