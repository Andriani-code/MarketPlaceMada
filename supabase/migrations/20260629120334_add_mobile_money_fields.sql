-- ============================================================================
-- MIGRATION: Ajout des champs Mobile Money pour les vendeurs
-- + Fonction RPC pour récupérer les paiements d'un artisan
-- ============================================================================

-- --------------------------------------------------------------------------
-- 1. Ajout des colonnes Mobile Money à la table vendeurs
-- --------------------------------------------------------------------------
ALTER TABLE public.vendeurs
  ADD COLUMN IF NOT EXISTS operateur_mobile text DEFAULT 'MVola',
  ADD COLUMN IF NOT EXISTS numero_mobile text,
  ADD COLUMN IF NOT EXISTS nom_proprietaire_compte text;

COMMENT ON COLUMN public.vendeurs.operateur_mobile IS 'Opérateur Mobile Money (MVola, Orange Money, Airtel Money)';
COMMENT ON COLUMN public.vendeurs.numero_mobile IS 'Numéro Mobile Money du vendeur';
COMMENT ON COLUMN public.vendeurs.nom_proprietaire_compte IS 'Nom du propriétaire du compte Mobile Money';

-- --------------------------------------------------------------------------
-- 2. Mise à jour des vendeurs existants avec leurs infos Mobile Money
-- --------------------------------------------------------------------------
UPDATE public.vendeurs
SET operateur_mobile = 'MVola',
    numero_mobile = '+261 32 11 234 56',
    nom_proprietaire_compte = 'Rova Artisan'
WHERE nom_boutique = 'Artisan Rova' AND numero_mobile IS NULL;

UPDATE public.vendeurs
SET operateur_mobile = 'Orange Money',
    numero_mobile = '+261 33 22 345 67',
    nom_proprietaire_compte = 'Bois et Traditions'
WHERE nom_boutique = 'Bois et Traditions' AND numero_mobile IS NULL;

UPDATE public.vendeurs
SET operateur_mobile = 'MVola',
    numero_mobile = '+261 34 33 456 78',
    nom_proprietaire_compte = 'Mode & Confections'
WHERE nom_boutique = 'Mode & Confections' AND numero_mobile IS NULL;

UPDATE public.vendeurs
SET operateur_mobile = 'Orange Money',
    numero_mobile = '+261 32 44 567 89',
    nom_proprietaire_compte = 'Déco Malgache'
WHERE nom_boutique = 'Déco Malgache' AND numero_mobile IS NULL;

-- --------------------------------------------------------------------------
-- 3. Fonction RPC : récupérer les paiements en attente d'un artisan
--    La relation est : paiements ← commandes → detail_commandes → produits → vendeurs
-- --------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.get_paiements_artisan(p_id_vendeur uuid)
RETURNS TABLE(
  id_paiement integer,
  montant numeric,
  mode_paiement text,
  statut_paiement text,
  date_paiement timestamp with time zone,
  reference_paiement text,
  numero_expediteur text,
  capture_ecran text,
  id_commande integer,
  id_client uuid
) LANGUAGE plpgsql AS $$
BEGIN
  RETURN QUERY
  SELECT DISTINCT p.id_paiement, p.montant, p.mode_paiement::text, p.statut_paiement::text,
         p.date_paiement, p.reference_paiement, p.numero_expediteur, p.capture_ecran,
         c.id_commande, c.id_client
  FROM public.paiements p
  JOIN public.commandes c ON c.id_paiement = p.id_paiement
  JOIN public.detail_commandes dc ON dc.id_commande = c.id_commande
  JOIN public.produits pr ON pr.id_produit = dc.id_produit
  WHERE pr.id_vendeur = p_id_vendeur
    AND p.statut_paiement IN ('EN_ATTENTE', 'A_VERIFIER')
  ORDER BY p.date_paiement DESC;
END;
$$;
