-- ============================================================================
-- SEED DATA : Données de test basées sur les mocks de l'UI Flutter
-- ============================================================================

-- Activation de l'extension pgcrypto pour bcrypt (gen_salt + crypt)
CREATE EXTENSION IF NOT EXISTS pgcrypto;
-- UUID du client existant dans auth.users : d664f310-792a-467b-9058-fdd39e0e702d
-- ============================================================================

-- --------------------------------------------------------------------------
-- 1. Création de l'utilisateur dans public.utilisateurs
--    (référence l'UUID existant dans auth.users)
-- --------------------------------------------------------------------------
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

-- --------------------------------------------------------------------------
-- 2. Création des utilisateurs vendeurs dans auth.users + public.utilisateurs
-- --------------------------------------------------------------------------
INSERT INTO auth.users (id, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_sent_at)
VALUES
  ('a0000000-0000-0000-0000-000000000001', 'artisan.rova@marketplacemada.mg',  extensions.crypt('vendeur123', extensions.gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{}', now(), now(), now()),
  ('a0000000-0000-0000-0000-000000000002', 'bois.traditions@marketplacemada.mg', extensions.crypt('vendeur123', extensions.gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{}', now(), now(), now()),
  ('a0000000-0000-0000-0000-000000000003', 'mode.confections@marketplacemada.mg', extensions.crypt('vendeur123', extensions.gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{}', now(), now(), now()),
  ('a0000000-0000-0000-0000-000000000004', 'deco.malgache@marketplacemada.mg',   extensions.crypt('vendeur123', extensions.gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{}', now(), now(), now())
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.utilisateurs (id, nom, prenom, role, est_actif)
VALUES
  ('a0000000-0000-0000-0000-000000000001', 'Rova',     'Artisan',    'VENDEUR', true),
  ('a0000000-0000-0000-0000-000000000002', 'Traditions', 'Bois et',   'VENDEUR', true),
  ('a0000000-0000-0000-0000-000000000003', 'Confections','Mode &',    'VENDEUR', true),
  ('a0000000-0000-0000-0000-000000000004', 'Malgache',  'Déco',      'VENDEUR', true)
ON CONFLICT (id) DO NOTHING;

-- --------------------------------------------------------------------------
-- 3. Création des vendeurs dans public.vendeurs
-- --------------------------------------------------------------------------
INSERT INTO public.vendeurs (id, nom_boutique, description, logo_boutique, statut_validation) VALUES
  ('a0000000-0000-0000-0000-000000000001', 'Artisan Rova',
   'Artisanat & Vannerie – créations en fibres naturelles.',
   'https://img.rocket.new/generatedImages/rocket_gen_img_1c4cdb119-1768491987787.png',
   'VALIDE'),
  ('a0000000-0000-0000-0000-000000000002', 'Bois et Traditions',
   'Sculpture sur bois – meubles et objets décoratifs.',
   'https://images.unsplash.com/photo-1617857584972-71f63e831c1b',
   'VALIDE'),
  ('a0000000-0000-0000-0000-000000000003', 'Mode & Confections',
   'Mode et accessoires en wax et tissus malgaches.',
   'https://images.unsplash.com/photo-1611202335960-b7daf8627da8',
   'VALIDE'),
  ('a0000000-0000-0000-0000-000000000004', 'Déco Malgache',
   'Maison & Décoration – paniers, vannerie et objets déco.',
   'https://images.unsplash.com/photo-1682354004005-9454a5b5e8f7',
   'VALIDE')
ON CONFLICT (id) DO NOTHING;

-- --------------------------------------------------------------------------
-- 4. CATÉGORIES (15 catégories issues de categories_screen.dart)
-- --------------------------------------------------------------------------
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

-- --------------------------------------------------------------------------
-- 5. PRODUITS (6 produits avec images issues de category_detail_screen.dart)
--    Note : les id_categorie sont résolus par sous-requêtes pour éviter
--    les problèmes si les catégories existent déjà avec des IDs différents.
-- --------------------------------------------------------------------------
INSERT INTO public.produits (nom, description, prix, stock, id_categorie, id_vendeur)
SELECT * FROM (VALUES
  ('Sac en raphia fait main',
   'Sac en raphia tressé à la main avec anses en cuir. Fabriqué par des artisans malgaches.',
   60000, 15, (SELECT id_categorie FROM categories WHERE nom = 'Artisanat'), 'a0000000-0000-0000-0000-000000000001'::uuid),
  ('Éléphant en bois sculpté',
   'Sculpture d''éléphant en bois de rose foncé, sculptée à la main. Pièce unique.',
   45000, 8, (SELECT id_categorie FROM categories WHERE nom = 'Artisanat'), 'a0000000-0000-0000-0000-000000000002'::uuid),
  ('Robe en wax',
   'Robe en wax aux motifs colorés rouges, verts et jaunes. Coupe évasée.',
   70000, 12, (SELECT id_categorie FROM categories WHERE nom = 'Mode & Accessoires'), 'a0000000-0000-0000-0000-000000000003'::uuid),
  ('Panier mural décoratif',
   'Panier mural tressé avec motif géométrique noir et beige. Décoration intérieure.',
   35000, 25, (SELECT id_categorie FROM categories WHERE nom = 'Maison & Décoration'), 'a0000000-0000-0000-0000-000000000004'::uuid),
  ('Ustensiles en bois',
   'Ensemble de cuillère et fourchette en bois dans un support rond.',
   25000, 30, (SELECT id_categorie FROM categories WHERE nom = 'Artisanat'), 'a0000000-0000-0000-0000-000000000002'::uuid),
  ('Panier avec couvercle',
   'Panier tressé avec couvercle, motif noir et beige. Idéal pour rangement.',
   40000, 20, (SELECT id_categorie FROM categories WHERE nom = 'Maison & Décoration'), 'a0000000-0000-0000-0000-000000000001'::uuid)
) AS p(nom, description, prix, stock, id_categorie, id_vendeur)
WHERE NOT EXISTS (SELECT 1 FROM produits WHERE produits.nom = p.nom);

-- --------------------------------------------------------------------------
-- 6. IMAGES_PRODUITS (1 image par produit)
-- --------------------------------------------------------------------------
INSERT INTO public.images_produits (image_url, ordre, id_produit)
SELECT * FROM (VALUES
  ('https://img.rocket.new/generatedImages/rocket_gen_img_199eb8512-1766966892932.png', 1, (SELECT id_produit FROM produits WHERE nom = 'Sac en raphia fait main')),
  ('https://img.rocket.new/generatedImages/rocket_gen_img_16415336e-1772237325895.png', 1, (SELECT id_produit FROM produits WHERE nom = 'Éléphant en bois sculpté')),
  ('https://img.rocket.new/generatedImages/rocket_gen_img_14ccc7b51-1772633809152.png', 1, (SELECT id_produit FROM produits WHERE nom = 'Robe en wax')),
  ('https://images.unsplash.com/photo-1734456415428-7c773f1aa049',                      1, (SELECT id_produit FROM produits WHERE nom = 'Panier mural décoratif')),
  ('https://images.unsplash.com/photo-1664794507691-bb6b28794883',                      1, (SELECT id_produit FROM produits WHERE nom = 'Ustensiles en bois')),
  ('https://images.unsplash.com/photo-1732408577748-d0077218fe0d',                      1, (SELECT id_produit FROM produits WHERE nom = 'Panier avec couvercle'))
) AS i(image_url, ordre, id_produit)
WHERE NOT EXISTS (SELECT 1 FROM images_produits WHERE images_produits.image_url = i.image_url);

-- --------------------------------------------------------------------------
-- 7. NOTIFICATIONS (7 notifications issues de notifications_screen.dart)
-- --------------------------------------------------------------------------
INSERT INTO public.notifications (id_client, type, titre, message, est_lue, reference_type, reference_id, lien_action, date_creation)
SELECT * FROM (VALUES
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'COMMANDE'::type_notification, 'Commande expédiée !',
   'Votre commande #CMD-2024-001 a été expédiée. Livraison prévue dans 2-3 jours.', false, 'commande'::text, 1, '/orders/1', now() - interval '2 hours'),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'PROMO'::type_notification,    'Offre spéciale – 20% de réduction',
   'Profitez de 20% de réduction sur toute la catégorie Artisanat ce week-end !', false, 'promotion'::text, NULL, '/categories/artisanat', now() - interval '5 hours'),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'FAVORI'::type_notification,   'Produit favori de retour en stock',
   'Le "Sac en raphia fait main" de Artisan Rova est de nouveau disponible.',    true,  'produit'::text, 1, '/products/1', now() - interval '1 day'),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'COMMANDE'::type_notification, 'Commande livrée',
   'Votre commande #CMD-2024-002 a été livrée avec succès. Donnez votre avis !', true,  'commande'::text, 2, '/orders/2', now() - interval '2 days'),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'VENDEUR'::type_notification,  'Nouveau produit de Bois et Traditions',
   'Bois et Traditions a ajouté 5 nouveaux produits à sa boutique.',              true,  'vendeur'::text, NULL, '/stores/a0000000-0000-0000-0000-000000000002', now() - interval '3 days'),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'PROMO'::type_notification,    'Vente flash – 24h seulement',
   'Jusqu''à 40% de réduction sur une sélection de bijoux et montres.',          true,  'promotion'::text, NULL, '/categories/bijoux', now() - interval '4 days'),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'COMMANDE'::type_notification, 'Commande confirmée',
   'Votre commande #CMD-2024-003 a été confirmée par le vendeur.',                true,  'commande'::text, 3, '/orders/3', now() - interval '5 days')
) AS n(id_client, type, titre, message, est_lue, reference_type, reference_id, lien_action, date_creation)
WHERE NOT EXISTS (SELECT 1 FROM notifications WHERE notifications.titre = n.titre);

-- --------------------------------------------------------------------------
-- 8. ADRESSES (adresse de livraison issue de profile_addresses_widget.dart)
-- --------------------------------------------------------------------------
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

-- --------------------------------------------------------------------------
-- 9. FAVORIS_VENDEURS (tous les vendeurs en favoris)
-- --------------------------------------------------------------------------
INSERT INTO public.favoris_vendeurs (id_client, id_vendeur)
SELECT * FROM (VALUES
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'a0000000-0000-0000-0000-000000000001'::uuid),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'a0000000-0000-0000-0000-000000000002'::uuid),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'a0000000-0000-0000-0000-000000000003'::uuid),
  ('d664f310-792a-467b-9058-fdd39e0e702d'::uuid, 'a0000000-0000-0000-0000-000000000004'::uuid)
) AS f(id_client, id_vendeur)
ON CONFLICT (id_client, id_vendeur) DO NOTHING;

-- ============================================================================
-- Fin du seed
-- UUID client utilisé : d664f310-792a-467b-9058-fdd39e0e702d
-- ============================================================================
