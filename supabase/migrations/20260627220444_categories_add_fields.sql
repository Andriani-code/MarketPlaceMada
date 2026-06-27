BEGIN;

INSERT INTO categories (
    nom,
    description,
    icon_name,
    color,
    bg_color
)
VALUES
(
    'Artisanat',
    'Produits artisanaux malgaches faits main',
    'shopping_bag',
    '#2A5F2A',
    '#E8F5E8'
),
(
    'Mode & Accessoires',
    'Vêtements et accessoires traditionnels',
    'checkroom',
    '#F5A623',
    '#FFF3E0'
),
(
    'Maison & Décoration',
    'Décoration et objets pour la maison',
    'spa',
    '#2A5F2A',
    '#E8F5E8'
),
(
    'Beauté & Bien-être',
    'Produits naturels et soins',
    'volunteer_activism',
    '#E91E8C',
    '#FCE4EC'
),
(
    'Alimentation',
    'Produits alimentaires artisanaux malgaches',
    'kitchen',
    '#F5A623',
    '#FFF3E0'
),
(
    'Bijoux & Montres',
    'Bijoux et montres artisanaux',
    'watch',
    '#9E9E9E',
    '#F5F5F5'
)
ON CONFLICT (nom)
DO UPDATE SET
    description = EXCLUDED.description,
    icon_name = EXCLUDED.icon_name,
    color = EXCLUDED.color,
    bg_color = EXCLUDED.bg_color;

COMMIT;