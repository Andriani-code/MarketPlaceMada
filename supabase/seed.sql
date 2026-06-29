-- ============================================================================
-- SEED DATA : Données de test complètes
-- ============================================================================
-- USAGE : Coller dans Supabase Dashboard → SQL Editor et exécuter
--         ou exécuter via `supabase db reset`
--
-- UUID du client existant dans auth.users : d664f310-792a-467b-9058-fdd39e0e702d
-- ============================================================================

-- Activation de l'extension pgcrypto
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- ============================================================================
-- 1. UTILISATEURS
-- ============================================================================

-- 1a. Client existant
INSERT INTO public.utilisateurs (id, nom, prenom, telephone, adresse, photo_profil, role, est_actif)
SELECT
  'd664f310-792a-467b-9058-fdd39e0e702d',
  'Andrianina',
  'Rakoto',
  '+261 34 12 345 67',
  'Lot II K 15 Andohatapenaka, Antananarivo 101',
  '',
  'CLIENT',
  true
WHERE NOT EXISTS (SELECT 1 FROM public.utilisateurs WHERE id = 'd664f310-792a-467b-9058-fdd39e0e702d');

-- 1b. Vendeurs dans auth.users
INSERT INTO auth.users (id, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_sent_at)
VALUES
  ('a0000000-0000-0000-0000-000000000001', 'artisan.rova@marketplacemada.mg',  crypt('vendeur123', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{}', now(), now(), now()),
  ('a0000000-0000-0000-0000-000000000002', 'bois.traditions@marketplacemada.mg', crypt('vendeur123', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{}', now(), now(), now()),
  ('a0000000-0000-0000-0000-000000000003', 'mode.confections@marketplacemada.mg', crypt('vendeur123', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{}', now(), now(), now()),
  ('a0000000-0000-0000-0000-000000000004', 'deco.malgache@marketplacemada.mg',   crypt('vendeur123', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{}', now(), now(), now())
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.utilisateurs (id, nom, prenom, role, telephone, est_actif)
VALUES
  ('a0000000-0000-0000-0000-000000000001', 'Rova',     'Artisan',    'VENDEUR', '+261 32 11 234 56', true),
  ('a0000000-0000-0000-0000-000000000002', 'Traditions', 'Bois et',   'VENDEUR', '+261 33 22 345 67', true),
  ('a0000000-0000-0000-0000-000000000003', 'Confections','Mode &',    'VENDEUR', '+261 34 33 456 78', true),
  ('a0000000-0000-0000-0000-000000000004', 'Malgache',  'Déco',      'VENDEUR', '+261 32 44 567 89', true)
ON CONFLICT (id) DO NOTHING;

-- 1c. Second client test (compte test)
INSERT INTO auth.users (id, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_sent_at)
SELECT
  gen_random_uuid(),
  'test@marketplacemada.mg',
  crypt('test123456', gen_salt('bf')),
  now(),
  '{"provider":"email","providers":["email"]}',
  '{}',
  now(),
  now(),
  now()
WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email = 'test@marketplacemada.mg');

INSERT INTO public.utilisateurs (id, nom, prenom, telephone, adresse, photo_profil, role, est_actif)
SELECT
  id,
  'Test',
  'User',
  '+261 34 00 000 00',
  'Lot II K 15 Andohatapenaka, Antananarivo 101',
  '',
  'CLIENT',
  true
FROM auth.users
WHERE email = 'test@marketplacemada.mg'
  AND NOT EXISTS (SELECT 1 FROM public.utilisateurs WHERE id = (SELECT id FROM auth.users WHERE email = 'test@marketplacemada.mg'));

-- ============================================================================
-- 2. VENDEURS (avec infos Mobile Money)
-- ============================================================================
INSERT INTO public.vendeurs (id, nom_boutique, description, logo_boutique, statut_validation, operateur_mobile, numero_mobile, nom_proprietaire_compte) VALUES
  ('a0000000-0000-0000-0000-000000000001', 'Artisan Rova',
   'Artisanat & Vannerie – créations en fibres naturelles.',
   'https://img.rocket.new/generatedImages/rocket_gen_img_1c4cdb119-1768491987787.png',
   'VALIDE'::statut_validation, 'MVola', '+261 32 11 234 56', 'Rova Artisan'),
  ('a0000000-0000-0000-0000-000000000002', 'Bois et Traditions',
   'Sculpture sur bois – meubles et objets décoratifs.',
   'https://images.unsplash.com/photo-1617857584972-71f63e831c1b',
   'VALIDE'::statut_validation, 'Orange Money', '+261 33 22 345 67', 'Bois et Traditions'),
  ('a0000000-0000-0000-0000-000000000003', 'Mode & Confections',
   'Mode et accessoires en wax et tissus malgaches.',
   'https://images.unsplash.com/photo-1611202335960-b7daf8627da8',
   'VALIDE'::statut_validation, 'MVola', '+261 34 33 456 78', 'Mode & Confections'),
  ('a0000000-0000-0000-0000-000000000004', 'Déco Malgache',
   'Maison & Décoration – paniers, vannerie et objets déco.',
   'https://images.unsplash.com/photo-1682354004005-9454a5b5e8f7',
   'VALIDE'::statut_validation, 'Orange Money', '+261 32 44 567 89', 'Déco Malgache')
ON CONFLICT (id) DO NOTHING;

-- ============================================================================
-- 3. CATÉGORIES
-- ============================================================================
INSERT INTO public.categories (nom, description, icon_name, color, bg_color) VALUES
  ('Artisanat',               'Créations uniques faites à la main par des artisans malgaches.',         'shopping_bag',        '#2A5F2A', '#E8F5E8'),
  ('Mode & Accessoires',      'Vêtements et accessoires tendance inspirés de Madagascar.',              'checkroom',           '#F5A623', '#FFF3E0'),
  ('Maison & Décoration',     'Décorez votre intérieur avec des pièces authentiques.',                 'spa',                 '#2A5F2A', '#E8F5E8'),
  ('Beauté & Bien-être',      'Produits naturels pour prendre soin de vous.',                           'volunteer_activism',  '#E91E8C', '#FCE4EC'),
  ('Alimentation',            'Saveurs et produits du terroir malgache.',                               'kitchen',             '#F5A623', '#FFF3E0'),
  ('Bijoux & Montres',        'Bijoux artisanaux et montres élégantes.',                                'watch',               '#9E9E9E', '#F5F5F5'),
  ('Jeux & Jouets',           'Jeux traditionnels et jouets faits main.',                               'toys',                '#F5A623', '#FFF9C4'),
  ('Produits d''Épicerie',    'Produits d''épicerie fine et spécialités locales.',                      'local_grocery_store', '#8D6E63', '#EFEBE9'),
  ('Art Malgache',            'Peintures, sculptures et œuvres d''art malgaches.',                      'palette',             '#8D6E63', '#EFEBE9'),
  ('Vanille',                 'Vanille de Madagascar, la meilleure du monde.',                          'local_florist',       '#8D6E63', '#EFEBE9'),
  ('Musique & Instruments',   'Instruments de musique traditionnels malgaches.',                        'music_note',          '#F5A623', '#FFF9C4'),
  ('Santé',                   'Produits de santé naturels et bien-être.',                               'local_hospital',      '#E53935', '#FFEBEE'),
  ('Sports & Loisirs',        'Articles de sport et loisirs.',                                          'sports_soccer',       '#2A5F2A', '#E8F5E8'),
  ('Vêtements Traditionnels', 'Lamba, habits traditionnels et accessoires.',                            'dry_cleaning',        '#E91E8C', '#FCE4EC'),
  ('Papeterie',               'Cartes, carnets et papeterie artisanale.',                               'edit_note',           '#F5A623', '#FFF9C4')
ON CONFLICT (nom) DO NOTHING;

-- ============================================================================
-- 4. PRODUITS
-- ============================================================================
INSERT INTO public.produits (id_produit, nom, description, prix, stock, id_categorie, id_vendeur, statut_produit)
SELECT * FROM (VALUES
  (1, 'Sac en raphia fait main',
   'Sac en raphia tressé à la main avec anses en cuir. Fabriqué par des artisans malgaches.',
   60000, 15, (SELECT id_categorie FROM categories WHERE nom = 'Artisanat'), 'a0000000-0000-0000-0000-000000000001'::uuid, 'ACTIF'::statut_produit),
  (2, 'Éléphant en bois sculpté',
   'Sculpture d''éléphant en bois de rose foncé, sculptée à la main. Pièce unique.',
   45000, 8, (SELECT id_categorie FROM categories WHERE nom = 'Artisanat'), 'a0000000-0000-0000-0000-000000000002'::uuid, 'ACTIF'::statut_produit),
  (3, 'Robe en wax',
   'Robe en wax aux motifs colorés rouges, verts et jaunes. Coupe évasée.',
   70000, 12, (SELECT id_categorie FROM categories WHERE nom = 'Mode & Accessoires'), 'a0000000-0000-0000-0000-000000000003'::uuid, 'ACTIF'::statut_produit),
  (4, 'Panier mural décoratif',
   'Panier mural tressé avec motif géométrique noir et beige. Décoration intérieure.',
   35000, 25, (SELECT id_categorie FROM categories WHERE nom = 'Maison & Décoration'), 'a0000000-0000-0000-0000-000000000004'::uuid, 'ACTIF'::statut_produit),
  (5, 'Ustensiles en bois',
   'Ensemble de cuillère et fourchette en bois dans un support rond.',
   25000, 30, (SELECT id_categorie FROM categories WHERE nom = 'Artisanat'), 'a0000000-0000-0000-0000-000000000002'::uuid, 'ACTIF'::statut_produit),
  (6, 'Panier avec couvercle',
   'Panier tressé avec couvercle, motif noir et beige. Idéal pour rangement.',
   40000, 20, (SELECT id_categorie FROM categories WHERE nom = 'Maison & Décoration'), 'a0000000-0000-0000-0000-000000000001'::uuid, 'ACTIF'::statut_produit),
  (7, 'Bougies parfumées à la vanille',
   'Lot de 3 bougies artisanales à la vanille de Madagascar. Contenant en verre recyclé.',
   15000, 40, (SELECT id_categorie FROM categories WHERE nom = 'Maison & Décoration'), 'a0000000-0000-0000-0000-000000000004'::uuid, 'ACTIF'::statut_produit),
  (8, 'Collier en perles de Madagascar',
   'Collier fait main en perles de verre et pierres semi-précieuses. Longueur 45 cm.',
   22000, 18, (SELECT id_categorie FROM categories WHERE nom = 'Bijoux & Montres'), 'a0000000-0000-0000-0000-000000000001'::uuid, 'ACTIF'::statut_produit),
  (9, 'Lamba traditionnel',
   'Lamba en soie sauvage tissée à la main. Motif traditionnel malgache.',
   85000, 5, (SELECT id_categorie FROM categories WHERE nom = 'Vêtements Traditionnels'), 'a0000000-0000-0000-0000-000000000003'::uuid, 'ACTIF'::statut_produit),
  (10, 'Valve de vanille naturelle',
    'Gousses de vanille de Madagascar, qualité premium. Sachet de 5 gousses.',
    12000, 100, (SELECT id_categorie FROM categories WHERE nom = 'Vanille'), 'a0000000-0000-0000-0000-000000000004'::uuid, 'ACTIF'::statut_produit)
) AS p(id_produit, nom, description, prix, stock, id_categorie, id_vendeur, statut_produit)
WHERE NOT EXISTS (SELECT 1 FROM produits WHERE produits.nom = p.nom);

-- ============================================================================
-- 5. IMAGES_PRODUITS
-- ============================================================================
INSERT INTO public.images_produits (image_url, ordre, id_produit)
SELECT * FROM (VALUES
  ('https://img.rocket.new/generatedImages/rocket_gen_img_199eb8512-1766966892932.png', 1, 1),
  ('https://img.rocket.new/generatedImages/rocket_gen_img_16415336e-1772237325895.png', 1, 2),
  ('https://img.rocket.new/generatedImages/rocket_gen_img_14ccc7b51-1772633809152.png', 1, 3),
  ('https://images.unsplash.com/photo-1734456415428-7c773f1aa049',                      1, 4),
  ('https://images.unsplash.com/photo-1664794507691-bb6b28794883',                      1, 5),
  ('https://images.unsplash.com/photo-1732408577748-d0077218fe0d',                      1, 6),
  ('https://images.unsplash.com/photo-1602874801007-bd36e33f1ab7',                      1, 7),
  ('https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f',                      1, 8),
  ('https://images.unsplash.com/photo-1598965402089-897ce52e8355',                      1, 9),
  ('https://images.unsplash.com/photo-1587049352851-8d4e8915a7c3',                      1, 10)
) AS i(image_url, ordre, id_produit)
WHERE NOT EXISTS (SELECT 1 FROM images_produits WHERE images_produits.id_produit = i.id_produit AND images_produits.ordre = 1);

-- ============================================================================
-- 6. FAVORIS (produits favoris du client)
-- ============================================================================
INSERT INTO public.favoris (id_client, id_produit, date_ajout)
SELECT * FROM (VALUES
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 1, now() - interval '3 days'),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 2, now() - interval '5 days'),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 3, now() - interval '1 day'),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 8, now() - interval '2 days')
) AS f(id_client, id_produit, date_ajout)
ON CONFLICT (id_client, id_produit) DO NOTHING;

-- ============================================================================
-- 7. ADRESSES
-- ============================================================================
INSERT INTO public.adresses (id_client, libelle, adresse, ville, code_postal, telephone, est_principale)
SELECT
  'd664f310-792a-467b-9058-fdd39e0e702d',
  'Adresse principale',
  'Lot II K 15 Andohatapenaka',
  'Antananarivo',
  '101',
  '+261 34 12 345 67',
  true
WHERE NOT EXISTS (SELECT 1 FROM adresses WHERE adresses.id_client = 'd664f310-792a-467b-9058-fdd39e0e702d' AND adresses.est_principale = true);

-- ============================================================================
-- 8. FAVORIS_VENDEURS
-- ============================================================================
INSERT INTO public.favoris_vendeurs (id_client, id_vendeur)
SELECT * FROM (VALUES
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'a0000000-0000-0000-0000-000000000001'::uuid),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'a0000000-0000-0000-0000-000000000002'::uuid),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'a0000000-0000-0000-0000-000000000003'::uuid),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'a0000000-0000-0000-0000-000000000004'::uuid)
) AS f(id_client, id_vendeur)
ON CONFLICT (id_client, id_vendeur) DO NOTHING;

-- ============================================================================
-- 9. PAIEMENTS
--    Créés AVANT les commandes (FK commandes → paiements)
-- ============================================================================
INSERT INTO public.paiements (id_paiement, montant, mode_paiement, date_paiement, reference_paiement, numero_expediteur, capture_ecran, statut_paiement)
SELECT * FROM (VALUES
  (1, 170000, 'MVOLA'::mode_paiement,        now() - interval '1 hour',
   'PAY-MV-2026-001', '+261 34 12 345 67', NULL, 'EN_ATTENTE'::statut_paiement),
  (2, 130000, 'ORANGE_MONEY'::mode_paiement, now() - interval '3 days',
   'PAY-OM-2026-002', '+261 34 12 345 67',
   'https://images.unsplash.com/photo-1616077168070-5cb5f5f0c3f0',
   'VALIDE'::statut_paiement),
  (3, 80000,  'MVOLA'::mode_paiement,        now() - interval '1 day',
   'PAY-MV-2026-003', '+261 34 12 345 67',
   'https://images.unsplash.com/photo-1616077168070-5cb5f5f0c3f0',
   'A_VERIFIER'::statut_paiement)
) AS p(id_paiement, montant, mode_paiement, date_paiement, reference_paiement, numero_expediteur, capture_ecran, statut_paiement)
WHERE NOT EXISTS (SELECT 1 FROM paiements WHERE paiements.id_paiement = p.id_paiement);

-- ============================================================================
-- 10. COMMANDES (avec id_artisan)
--     Chaque commande est liée à UN SEUL artisan
-- ============================================================================
INSERT INTO public.commandes (id_commande, date_commande, statut_commande, montant_total, adresse_livraison, id_client, id_paiement, id_artisan)
SELECT * FROM (VALUES
  -- Commande 1 : Artisan Rova – Sac en raphia x2 + Panier avec couvercle x1 → 160000 + frais 10000 = 170000
  (1, now() - interval '1 hour',  'EN_ATTENTE'::statut_commande, 170000,
   'Lot II K 15 Andohatapenaka, Antananarivo 101',
   'd664f310-792a-467b-9058-fdd39e0e702d'::uuid, 1,
   'a0000000-0000-0000-0000-000000000001'::uuid),
  -- Commande 2 : Bois et Traditions – Éléphant en bois x1 + Ustensiles en bois x3 → 120000 + frais 10000 = 130000
  (2, now() - interval '3 days', 'LIVREE'::statut_commande,      130000,
   'Lot II K 15 Andohatapenaka, Antananarivo 101',
   'd664f310-792a-467b-9058-fdd39e0e702d'::uuid, 2,
   'a0000000-0000-0000-0000-000000000002'::uuid),
  -- Commande 3 : Mode & Confections – Robe en wax x1 → 70000 + frais 10000 = 80000
  (3, now() - interval '1 day',  'CONFIRMEE'::statut_commande,   80000,
   'Lot II K 15 Andohatapenaka, Antananarivo 101',
   'd664f310-792a-467b-9058-fdd39e0e702d'::uuid, 3,
   'a0000000-0000-0000-0000-000000000003'::uuid)
) AS c(id_commande, date_commande, statut_commande, montant_total, adresse_livraison, id_client, id_paiement, id_artisan)
WHERE NOT EXISTS (SELECT 1 FROM commandes WHERE commandes.id_commande = c.id_commande);

-- ============================================================================
-- 11. DETAIL_COMMANDES
-- ============================================================================
INSERT INTO public.detail_commandes (id_detail, id_commande, id_produit, quantite, prix_unitaire, sous_total)
SELECT * FROM (VALUES
  -- Commande 1 (Artisan Rova) : Sac en raphia x2 + Panier avec couvercle x1
  (1, 1, 1, 2, 60000, 120000),
  (2, 1, 6, 1, 40000, 40000),
  -- Commande 2 (Bois et Traditions) : Éléphant en bois x1 + Ustensiles en bois x3
  (3, 2, 2, 1, 45000, 45000),
  (4, 2, 5, 3, 25000, 75000),
  -- Commande 3 (Mode & Confections) : Robe en wax x1
  (5, 3, 3, 1, 70000, 70000)
) AS d(id_detail, id_commande, id_produit, quantite, prix_unitaire, sous_total)
WHERE NOT EXISTS (SELECT 1 FROM detail_commandes WHERE detail_commandes.id_detail = d.id_detail);

-- ============================================================================
-- 12. LIVRAISONS
-- ============================================================================
INSERT INTO public.livraisons (id_livraison, mode_livraison, adresse_livraison, date_expedition, date_livraison_prevue, date_livraison, statut_livraison, numero_suivi, id_commande)
SELECT * FROM (VALUES
  (1, 'STANDARD'::mode_livraison,
   'Lot II K 15 Andohatapenaka, Antananarivo 101',
   NULL,
   now() + interval '2 days',
   NULL,
   'EN_ATTENTE'::statut_livraison,
   NULL,
   1),
  (2, 'STANDARD'::mode_livraison,
   'Lot II K 15 Andohatapenaka, Antananarivo 101',
   now() - interval '1 day',
   now() - interval '1 hour',
   now() - interval '2 hours',
   'LIVREE'::statut_livraison,
   'MADA-CMD-002',
   2),
  (3, 'EXPRESS'::mode_livraison,
   'Lot II K 15 Andohatapenaka, Antananarivo 101',
   now() - interval '12 hours',
   now() + interval '1 day',
   NULL,
   'EXPEDIEE'::statut_livraison,
   'MADA-CMD-003',
   3)
) AS l(id_livraison, mode_livraison, adresse_livraison, date_expedition, date_livraison_prevue, date_livraison, statut_livraison, numero_suivi, id_commande)
WHERE NOT EXISTS (SELECT 1 FROM livraisons WHERE livraisons.id_livraison = l.id_livraison);

-- ============================================================================
-- 13. AVIS (produits notés par le client)
-- ============================================================================
INSERT INTO public.avis (note, commentaire, id_client, id_produit, date_avis)
SELECT * FROM (VALUES
  (5, 'Magnifique sculpture ! Les détails sont incroyables, le bois est de très belle qualité. Livraison rapide.',
   'd664f310-792a-467b-9058-fdd39e0e702d'::uuid, 2, now() - interval '2 days'),
  (4, 'Très beaux ustensiles, le bois est solide et bien fini. Parfait pour la cuisine quotidienne.',
   'd664f310-792a-467b-9058-fdd39e0e702d'::uuid, 5, now() - interval '2 days'),
  (5, 'Robe magnifique ! Les motifs wax sont sublimes et la coupe est parfaite. Je recommande.',
   'd664f310-792a-467b-9058-fdd39e0e702d'::uuid, 3, now() - interval '1 day'),
  (3, 'Bougies avec une odeur agréable mais le parfum vanille est un peu léger. Belle présentation.',
   'd664f310-792a-467b-9058-fdd39e0e702d'::uuid, 7, now())
) AS a(note, commentaire, id_client, id_produit, date_avis)
WHERE NOT EXISTS (SELECT 1 FROM avis WHERE avis.id_client = a.id_client AND avis.id_produit = a.id_produit);

-- ============================================================================
-- 14. NOTIFICATIONS
-- ============================================================================
INSERT INTO public.notifications (id_client, type, titre, message, est_lue, reference_type, reference_id, lien_action, date_creation)
SELECT * FROM (VALUES
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'COMMANDE'::type_notification, 'Commande expédiée !',
   'Votre commande #CMD-3 a été expédiée. Livraison prévue dans 1-2 jours.',
   false, 'commande'::text, 3, '/orders/3', now() - interval '12 hours'),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'PROMO'::type_notification,    'Offre spéciale – 20% de réduction',
   'Profitez de 20% de réduction sur toute la catégorie Artisanat ce week-end !',
   false, 'promotion'::text, NULL, '/categories/artisanat', now() - interval '5 hours'),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'FAVORI'::type_notification,   'Produit favori de retour en stock',
   'Le "Sac en raphia fait main" de Artisan Rova est de nouveau disponible.',
   true,  'produit'::text, 1, '/products/1', now() - interval '1 day'),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'COMMANDE'::type_notification, 'Commande livrée',
   'Votre commande #CMD-2 a été livrée avec succès. Donnez votre avis !',
   true,  'commande'::text, 2, '/orders/2', now() - interval '2 days'),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'VENDEUR'::type_notification,  'Nouveau produit de Bois et Traditions',
   'Bois et Traditions a ajouté 5 nouveaux produits à sa boutique.',
   true,  'vendeur'::text, NULL, '/stores/a0000000-0000-0000-0000-000000000002', now() - interval '3 days'),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'PROMO'::type_notification,    'Vente flash – 24h seulement',
   'Jusqu''à 40% de réduction sur une sélection de bijoux et montres.',
   true,  'promotion'::text, NULL, '/categories/bijoux', now() - interval '4 days'),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'COMMANDE'::type_notification, 'Commande confirmée',
   'Votre commande #CMD-1 a été confirmée par le vendeur.',
   true,  'commande'::text, 1, '/orders/1', now() - interval '5 days')
) AS n(id_client, type, titre, message, est_lue, reference_type, reference_id, lien_action, date_creation)
WHERE NOT EXISTS (SELECT 1 FROM notifications WHERE notifications.titre = n.titre);

-- ============================================================================
-- 15. PANIER (état initial : vide)
--     Le panier se remplit dynamiquement via l'application Flutter.
--     Décommentez les lignes ci-dessous pour pré-remplir le panier :
-- ============================================================================
-- INSERT INTO public.panier (id_client, id_produit, quantite)
-- SELECT * FROM (VALUES
--   ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 4, 1),
--   ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 7, 2)
-- ) AS p(id_client, id_produit, quantite)
-- WHERE NOT EXISTS (SELECT 1 FROM panier WHERE panier.id_client = p.id_client);

-- ============================================================================
-- 16. MISE À JOUR DES SÉQUENCES
--     Pour que les prochains INSERT auto-incrémentent correctement
-- ============================================================================
SELECT setval('paiements_id_paiement_seq',       COALESCE((SELECT MAX(id_paiement)       FROM paiements),       0) + 1);
SELECT setval('commandes_id_commande_seq',        COALESCE((SELECT MAX(id_commande)      FROM commandes),        0) + 1);
SELECT setval('detail_commandes_id_detail_seq',   COALESCE((SELECT MAX(id_detail)        FROM detail_commandes), 0) + 1);
SELECT setval('livraisons_id_livraison_seq',      COALESCE((SELECT MAX(id_livraison)     FROM livraisons),       0) + 1);
SELECT setval('produits_id_produit_seq',          COALESCE((SELECT MAX(id_produit)       FROM produits),         0) + 1);
SELECT setval('images_produits_id_image_seq',     COALESCE((SELECT MAX(id_image)         FROM images_produits),  0) + 1);
SELECT setval('avis_id_avis_seq',                 COALESCE((SELECT MAX(id_avis)          FROM avis),             0) + 1);
SELECT setval('favoris_id_favori_seq',            COALESCE((SELECT MAX(id_favori)        FROM favoris),          0) + 1);
SELECT setval('adresses_id_adresse_seq',          COALESCE((SELECT MAX(id_adresse)       FROM adresses),         0) + 1);
SELECT setval('notifications_id_notification_seq', COALESCE((SELECT MAX(id_notification) FROM notifications),    0) + 1);

-- ============================================================================
-- Fin du seed
-- ============================================================================
-- Résumé des données insérées :
--   Utilisateurs  : 1 client + 4 vendeurs + 1 compte test
--   Vendeurs      : 4 (avec coordonnées Mobile Money)
--   Catégories    : 15
--   Produits      : 10 (dont 4 nouveaux)
--   Images        : 10
--   Favoris       : 4 produits favoris
--   Adresses      : 1 adresse principale
--   Favoris vendeurs : 4 vendeurs suivis
--   Paiements     : 3 (dans différents statuts)
--   Commandes     : 3 (liées à 3 artisans différents)
--   Détails       : 5 lignes de détail
--   Livraisons    : 3 (EN_ATTENTE, LIVREE, EXPEDIEE)
--   Avis          : 4 évaluations
--   Notifications : 7
--   Panier        : vide (prêt à l'emploi)
-- ============================================================================
