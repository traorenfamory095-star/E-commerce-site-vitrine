const pool = require('./db')

async function test() {
  const { rows } = await pool.query('SELECT nom FROM produits')
  rows.forEach(p => console.log(p.nom))
}

test().catch(console.error).finally(() => pool.end())