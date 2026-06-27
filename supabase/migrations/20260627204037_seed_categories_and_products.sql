BEGIN;

-- =========================
-- 1. UTILISATEUR
-- =========================
INSERT INTO utilisateurs (
    id,
    nom,
    prenom,
    telephone,
    adresse,
    role
)
VALUES (
    'd664f310-792a-467b-9058-fdd39e0e702d',
    'Rakoto',
    'Jean',
    '0341234567',
    'Antananarivo',
    'VENDEUR'
)
ON CONFLICT (id) DO NOTHING;


-- =========================
-- 2. VENDEUR
-- =========================
INSERT INTO vendeurs (
    id,
    nom_boutique,
    description,
    logo_boutique,
    couverture_boutique,
    statut_validation
)
VALUES (
    'd664f310-792a-467b-9058-fdd39e0e702d',
    'Market Place Mada',
    'Boutique spécialisée dans les produits artisanaux malgaches.',
    NULL,
    NULL,
    'VALIDE'
)
ON CONFLICT (id) DO NOTHING;


-- =========================
-- 3. CATÉGORIES
-- =========================
INSERT INTO categories (nom, description)
VALUES
('Artisanat', 'Produits artisanaux malgaches faits main'),
('Maison & Décoration', 'Décoration et objets pour la maison'),
('Mode & Accessoires', 'Vêtements et accessoires traditionnels'),
('Beauté & Bien-être', 'Produits naturels et soins'),
('Raphia', 'Produits fabriqués en raphia'),
('Bois sculpté', 'Objets en bois artisanal'),
('Textile', 'Tissus et vêtements traditionnels')
ON CONFLICT (nom) DO NOTHING;


-- =========================
-- 4. PRODUITS
-- =========================
INSERT INTO produits (
    nom,
    description,
    prix,
    stock,
    id_categorie,
    id_vendeur
)
VALUES
(
    'Sac en raphia fait main',
    'Sac artisanal en raphia tissé à la main',
    60000,
    15,
    (SELECT id_categorie FROM categories WHERE nom = 'Raphia'),
    'd664f310-792a-467b-9058-fdd39e0e702d'
),
(
    'Éléphant en bois sculpté',
    'Sculpture artisanale en bois',
    45000,
    10,
    (SELECT id_categorie FROM categories WHERE nom = 'Bois sculpté'),
    'd664f310-792a-467b-9058-fdd39e0e702d'
),
(
    'Robe en wax traditionnelle',
    'Robe colorée en tissu wax',
    70000,
    8,
    (SELECT id_categorie FROM categories WHERE nom = 'Textile'),
    'd664f310-792a-467b-9058-fdd39e0e702d'
),
(
    'Panier mural décoratif',
    'Panier mural tissé à la main',
    35000,
    20,
    (SELECT id_categorie FROM categories WHERE nom = 'Maison & Décoration'),
    'd664f310-792a-467b-9058-fdd39e0e702d'
),
(
    'Huile essentielle ylang-ylang',
    'Huile naturelle extraite des fleurs',
    22000,
    30,
    (SELECT id_categorie FROM categories WHERE nom = 'Beauté & Bien-être'),
    'd664f310-792a-467b-9058-fdd39e0e702d'
);


-- =========================
-- 5. IMAGES PRODUITS
-- =========================
INSERT INTO images_produits (
    image_url,
    ordre,
    id_produit
)
VALUES
(
    'https://img.rocket.new/generatedImages/rocket_gen_img_1af089884-1772732598706.png',
    1,
    (SELECT id_produit FROM produits WHERE nom = 'Sac en raphia fait main')
),
(
    'https://images.unsplash.com/photo-1722532476187-70120c1dca4c',
    1,
    (SELECT id_produit FROM produits WHERE nom = 'Éléphant en bois sculpté')
),
(
    'https://img.rocket.new/generatedImages/rocket_gen_img_13b6e2cb6-1765354968164.png',
    1,
    (SELECT id_produit FROM produits WHERE nom = 'Robe en wax traditionnelle')
),
(
    'https://unsplash.com/.../4',
    1,
    (SELECT id_produit FROM produits WHERE nom = 'Panier mural décoratif')
),
(
    'https://unsplash.com/.../5',
    1,
    (SELECT id_produit FROM produits WHERE nom = 'Huile essentielle ylang-ylang')
);


-- =========================
-- 6. AVIS
-- =========================
INSERT INTO avis (
    note,
    commentaire,
    id_client,
    id_produit
)
VALUES
(
    5,
    'Très belle qualité artisanale malgache !',
    'd664f310-792a-467b-9058-fdd39e0e702d',
    (SELECT id_produit FROM produits WHERE nom = 'Sac en raphia fait main')
),
(
    4,
    'Produit bien fini et authentique',
    'd664f310-792a-467b-9058-fdd39e0e702d',
    (SELECT id_produit FROM produits WHERE nom = 'Éléphant en bois sculpté')
);


-- =========================
-- 7. FAVORIS
-- =========================
INSERT INTO favoris (
    id_client,
    id_produit
)
VALUES
(
    'd664f310-792a-467b-9058-fdd39e0e702d',
    (SELECT id_produit FROM produits WHERE nom = 'Sac en raphia fait main')
);

COMMIT;