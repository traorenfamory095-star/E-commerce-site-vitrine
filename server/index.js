const express = require('express')
const pool = require('./db')
const cors = require('cors')

const app = express()

app.use(express.json())
app.use(cors())

app.get('/api/categories', async (req, res) => {
  try {
    const { rows } = await pool.query('SELECT id, nom FROM categories ORDER BY id')
    res.json(rows)
  } catch (err) {
    console.error(err)
    res.status(500).json({ erreur: 'Erreur serveur' })
  }
})

app.get('/api/produits', async (req,res) => {
    try{
        const { rows } = await pool.query('SELECT * FROM produits ORDER BY id')
        res.json(rows)
    } catch (err) {
        console.error(err)
        res.status(500).json({erreur: 'Erreur serveur'})
    }
})

app.get('/api/produits/coups-de-coeur', async (req,res) => {
    try {
        const {rows} = await pool.query('SELECT * FROM produits WHERE est_coup_de_coeur = true ORDER BY id')
        res.json(rows)
    } catch(err) {
        console.error(err)
        res.status(500).json({erreur: 'Erreur serveur'})
    }
})

app.get('/api/produits/vedette', async (req,res) => {
    try {
        const { rows } = await pool.query('SELECT * FROM produits WHERE est_vedette = true')
        if(rows.length === 0) return res.status(404).json({ erreur: 'Aucun produit vedette' })
        res.json(rows[0])
    } catch(err) {
        console.error(err)
        res.status(500).json({erreur: 'Erreur serveur'})
    }
})

app.get('/api/produits/:id', async (req, res) => {
    try {
        const id = Number(req.params.id)

        if (!Number.isInteger(id) || id < 1) {
            return res.status(400).json({ erreur: 'Identifiant invalide' })
        }

        const { rows } = await pool.query('SELECT * FROM produits WHERE id = $1', [id])
        if (rows.length === 0) return res.status(404).json({ erreur: 'Produit introuvable' })
        res.json(rows[0])
    } catch (err) {
        console.error(err)
        res.status(500).json({ erreur: 'Erreur serveur' })
    }
})

app.listen(3000, () => {
  console.log('Serveur lancé sur http://localhost:3000')
})