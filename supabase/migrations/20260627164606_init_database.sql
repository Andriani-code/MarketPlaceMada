-- =====================================================
-- ENUM TYPES (Idempotent)
-- =====================================================

DO $$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'role_utilisateur') THEN
        CREATE TYPE role_utilisateur AS ENUM ('CLIENT', 'VENDEUR', 'ADMIN');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'statut_validation') THEN
        CREATE TYPE statut_validation AS ENUM ('EN_ATTENTE', 'VALIDE', 'REFUSE', 'SUSPENDU');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'statut_commande') THEN
        CREATE TYPE statut_commande AS ENUM ('EN_ATTENTE', 'CONFIRMEE', 'EN_PREPARATION', 'EXPEDIEE', 'LIVREE', 'ANNULEE');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'statut_paiement') THEN
        CREATE TYPE statut_paiement AS ENUM ('EN_ATTENTE', 'A_VERIFIER', 'VALIDE', 'REJETE');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'mode_paiement') THEN
        CREATE TYPE mode_paiement AS ENUM ('MVOLA', 'ORANGE_MONEY', 'AIRTEL_MONEY', 'VIREMENT_BANCAIRE', 'PAIEMENT_A_LA_LIVRAISON');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'mode_livraison') THEN
        CREATE TYPE mode_livraison AS ENUM ('A_DOMICILE', 'POINT_RELAIS', 'RETRAIT_BOUTIQUE');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'statut_livraison') THEN
        CREATE TYPE statut_livraison AS ENUM ('EN_ATTENTE', 'EXPEDIEE', 'EN_COURS', 'LIVREE', 'RETOUR');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'statut_produit') THEN
        CREATE TYPE statut_produit AS ENUM ('ACTIF', 'INACTIF', 'SUPPRIME');
    END IF;
END $$;

-- =====================================================
-- TABLES (Idempotent)
-- =====================================================

CREATE TABLE IF NOT EXISTS utilisateurs (
    id UUID PRIMARY KEY REFERENCES auth.users(id),
    nom TEXT NOT NULL,
    prenom TEXT NOT NULL,
    telephone TEXT,
    adresse TEXT,
    photo_profil TEXT,
    role role_utilisateur DEFAULT 'CLIENT',
    est_actif BOOLEAN DEFAULT TRUE,
    date_inscription TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS vendeurs (
    id UUID PRIMARY KEY REFERENCES utilisateurs(id),
    nom_boutique TEXT NOT NULL,
    description TEXT,
    logo_boutique TEXT,
    couverture_boutique TEXT,
    statut_validation statut_validation DEFAULT 'EN_ATTENTE',
    date_validation TIMESTAMPTZ
);

CREATE TABLE IF NOT EXISTS categories (
    id_categorie SERIAL PRIMARY KEY,
    nom TEXT NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE IF NOT EXISTS produits (
    id_produit SERIAL PRIMARY KEY,
    nom TEXT NOT NULL,
    description TEXT,
    prix DECIMAL(10,2) NOT NULL CHECK(prix >= 0),
    stock INTEGER NOT NULL CHECK(stock >= 0),
    date_ajout TIMESTAMPTZ DEFAULT now(),
    statut_produit statut_produit DEFAULT 'ACTIF',
    id_categorie INTEGER REFERENCES categories(id_categorie),
    id_vendeur UUID REFERENCES vendeurs(id)
);

CREATE TABLE IF NOT EXISTS images_produits (
    id_image SERIAL PRIMARY KEY,
    image_url TEXT NOT NULL,
    ordre INTEGER DEFAULT 1,
    id_produit INTEGER NOT NULL REFERENCES produits(id_produit)
);

CREATE TABLE IF NOT EXISTS favoris (
    id_favori SERIAL PRIMARY KEY,
    id_client UUID NOT NULL REFERENCES utilisateurs(id),
    id_produit INTEGER NOT NULL REFERENCES produits(id_produit),
    date_ajout TIMESTAMPTZ DEFAULT now(),
    UNIQUE(id_client, id_produit)
);

CREATE TABLE IF NOT EXISTS panier (
    id_panier SERIAL PRIMARY KEY,
    id_client UUID NOT NULL REFERENCES utilisateurs(id),
    id_produit INTEGER NOT NULL REFERENCES produits(id_produit),
    quantite INTEGER NOT NULL CHECK(quantite > 0),
    UNIQUE(id_client, id_produit)
);

CREATE TABLE IF NOT EXISTS paiements (
    id_paiement SERIAL PRIMARY KEY,
    montant DECIMAL(10,2) NOT NULL CHECK(montant >= 0),
    mode_paiement mode_paiement NOT NULL,
    date_paiement TIMESTAMPTZ DEFAULT now(),
    reference_paiement TEXT,
    numero_expediteur TEXT,
    capture_ecran TEXT,
    statut_paiement statut_paiement DEFAULT 'EN_ATTENTE'
);

CREATE TABLE IF NOT EXISTS commandes (
    id_commande SERIAL PRIMARY KEY,
    date_commande TIMESTAMPTZ DEFAULT now(),
    statut_commande statut_commande DEFAULT 'EN_ATTENTE',
    montant_total DECIMAL(10,2) NOT NULL CHECK(montant_total >= 0),
    adresse_livraison TEXT NOT NULL,
    id_client UUID NOT NULL REFERENCES utilisateurs(id),
    id_paiement INTEGER UNIQUE REFERENCES paiements(id_paiement)
);

CREATE TABLE IF NOT EXISTS detail_commandes (
    id_detail SERIAL PRIMARY KEY,
    id_commande INTEGER NOT NULL REFERENCES commandes(id_commande),
    id_produit INTEGER NOT NULL REFERENCES produits(id_produit),
    quantite INTEGER NOT NULL CHECK(quantite > 0),
    prix_unitaire DECIMAL(10,2) NOT NULL CHECK(prix_unitaire >= 0),
    sous_total DECIMAL(10,2) NOT NULL CHECK(sous_total >= 0)
);

CREATE TABLE IF NOT EXISTS livraisons (
    id_livraison SERIAL PRIMARY KEY,
    mode_livraison mode_livraison NOT NULL,
    adresse_livraison TEXT NOT NULL,
    date_expedition TIMESTAMPTZ,
    date_livraison_prevue TIMESTAMPTZ,
    date_livraison TIMESTAMPTZ,
    statut_livraison statut_livraison DEFAULT 'EN_ATTENTE',
    numero_suivi TEXT,
    id_commande INTEGER UNIQUE NOT NULL REFERENCES commandes(id_commande)
);

CREATE TABLE IF NOT EXISTS avis (
    id_avis SERIAL PRIMARY KEY,
    note INTEGER NOT NULL CHECK(note BETWEEN 1 AND 5),
    commentaire TEXT,
    date_avis TIMESTAMPTZ DEFAULT now(),
    id_client UUID NOT NULL REFERENCES utilisateurs(id),
    id_produit INTEGER NOT NULL REFERENCES produits(id_produit)
);
