-- =====================================================================
-- L'Atelier Kivu - schema.sql
-- Cree les 7 tables + les donnees de test.
-- Peut etre execute plusieurs fois : les anciennes tables sont supprimees d'abord.
-- A executer dans la base "atelier_kivu" (pgAdmin4 > Query Tool > F5).
-- =====================================================================

-- 0. Nettoyage (ordre inverse des dependances : on supprime d'abord les
--    tables qui POINTENT vers les autres)
DROP TABLE IF EXISTS lignes_commande;
DROP TABLE IF EXISTS commandes;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS messages_contact;
DROP TABLE IF EXISTS abonnes;
DROP TABLE IF EXISTS produits;
DROP TABLE IF EXISTS categories;

-- 1. Catalogue ---------------------------------------------------------
CREATE TABLE categories (
  id  SERIAL PRIMARY KEY,
  nom VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE produits (
  id                SERIAL PRIMARY KEY,
  categorie_id      INTEGER NOT NULL REFERENCES categories(id),
  nom               VARCHAR(100) NOT NULL,
  description       TEXT,
  prix              BIGINT NOT NULL CHECK (prix >= 0),
  image_url         VARCHAR(255) NOT NULL UNIQUE,
  stock             INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
  est_vedette       BOOLEAN NOT NULL DEFAULT FALSE,
  est_coup_de_coeur BOOLEAN NOT NULL DEFAULT FALSE,
  created_at        TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 2. Formulaires -------------------------------------------------------
CREATE TABLE messages_contact (
  id         SERIAL PRIMARY KEY,
  nom        VARCHAR(100) NOT NULL,
  email      VARCHAR(255) NOT NULL,
  message    TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE abonnes (
  id         SERIAL PRIMARY KEY,
  email      VARCHAR(255) NOT NULL UNIQUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 3. Commandes ---------------------------------------------------------
CREATE TABLE clients (
  id        SERIAL PRIMARY KEY,
  nom       VARCHAR(100) NOT NULL,
  email     VARCHAR(255) NOT NULL,
  telephone VARCHAR(30)
);

CREATE TABLE commandes (
  id         SERIAL PRIMARY KEY,
  client_id  INTEGER NOT NULL REFERENCES clients(id),
  total      BIGINT NOT NULL CHECK (total >= 0),
  statut     VARCHAR(20) NOT NULL DEFAULT 'en_attente'
             CHECK (statut IN ('en_attente', 'confirmee', 'expediee', 'livree', 'annulee')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE lignes_commande (
  id            SERIAL PRIMARY KEY,
  commande_id   INTEGER NOT NULL REFERENCES commandes(id),
  produit_id    INTEGER NOT NULL REFERENCES produits(id),
  quantite      INTEGER NOT NULL CHECK (quantite > 0),
  prix_unitaire BIGINT NOT NULL CHECK (prix_unitaire >= 0)  -- prix au moment de l'achat
);

-- =====================================================================
-- DONNEES DE TEST
-- =====================================================================

-- Les ids sont attribues dans l'ordre : 1=Paniers 2=Bijoux 3=Tissus 4=Objets
INSERT INTO categories (nom) VALUES
  ('Paniers'),
  ('Bijoux'),
  ('Tissus'),
  ('Objets');

-- 10 produits : 1 vedette, 4 coups de coeur, repartis dans les 4 categories
INSERT INTO produits
  (categorie_id, nom, description, prix, image_url, stock, est_vedette, est_coup_de_coeur)
VALUES
  -- Selection (ex-section « Nos produits »)
  (4, 'Yembe Traditionnel',
      'Tambour traditionnel sculpté et assemblé à la main, au son chaud et profond.',
      900000, 'image/article1.jpg', 8, FALSE, FALSE),
  (4, 'Lampe en bois',
      'Lampe artisanale en bois sculpté, pour une lumière douce et naturelle.',
      500000, 'image/article4.jpg', 12, FALSE, FALSE),
  (1, 'Éventail tissé',
      'Éventail tissé à la main en fibres naturelles, léger et résistant.',
      300000, 'image/article3.jpg', 20, FALSE, FALSE),
  (1, 'Sac et Éventail',
      'Ensemble sac et éventail en fibres tressées, assorti et pratique.',
      700000, 'image/article2.jpg', 6, FALSE, FALSE),
  (3, 'Tissus Lépi',
      'Tissus traditionnels aux motifs authentiques, idéaux pour la mode et la décoration.',
      400000, 'image/article5.jpg', 15, FALSE, FALSE),

  -- Produit vedette (celui qui s'etend sur 2 colonnes)
  (4, 'Statuettes en bois',
      'Statuettes sculptées dans un bois précieux, chaque veinure est unique.',
      600000, 'image/article7.jpg', 5, TRUE, FALSE),

  -- Coups de coeur (ex-section « Best-sellers »)
  (4, 'Transat en bambou',
      'Ce transat en bambou séduit par son esthétique naturelle et son design artisanal épuré. Sa structure pliable et ses finitions soignées en font un objet de détente à la fois authentique et pratique.',
      165000, 'image/best1.jpg', 10, FALSE, TRUE),
  (4, 'Miroir aux cauris',
      'Ce miroir aux motifs ethniques et cauris apporte une touche d''exotisme authentique. Son cadre en corde naturelle souligne un travail artisanal soigné et original.',
      225000, 'image/best2.jpg', 9, FALSE, TRUE),
  (2, 'Bijoux bois et métal doré',
      'Ces bijoux artisanaux marient avec raffinement la chaleur du bois précieux et l''éclat doré du métal. Chaque pièce dévoile un design sculptural unique, offrant une élégance intemporelle et naturelle.',
      100000, 'image/best5.jpg', 25, FALSE, TRUE),
  (4, 'Tabourets hauts en bambou',
      'Ces tabourets hauts en bambou allient élégance naturelle et touches colorées pour un style bohème. Leur assise incurvée et leur design artisanal apportent confort et caractère à tout espace de vie.',
      365000, 'image/best4.jpg', 7, FALSE, TRUE);
