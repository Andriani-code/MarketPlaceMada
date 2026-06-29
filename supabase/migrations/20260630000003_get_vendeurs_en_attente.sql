-- ============================================================================
-- MIGRATION: Fonctions RPC pour la validation des inscriptions vendeurs
-- ============================================================================

-- 1. Récupérer tous les vendeurs en attente de validation (avec leur profil)
CREATE OR REPLACE FUNCTION public.get_vendeurs_en_attente()
RETURNS TABLE(
  id uuid,
  nom_boutique text,
  description text,
  statut_validation text,
  operateur_mobile text,
  numero_mobile text,
  nom_proprietaire_compte text,
  nom text,
  prenom text,
  telephone text,
  date_inscription timestamp with time zone
) LANGUAGE plpgsql AS $$
BEGIN
  RETURN QUERY
  SELECT
    v.id,
    v.nom_boutique,
    v.description,
    v.statut_validation::text,
    v.operateur_mobile,
    v.numero_mobile,
    v.nom_proprietaire_compte,
    u.nom,
    u.prenom,
    u.telephone,
    u.date_inscription
  FROM public.vendeurs v
  JOIN public.utilisateurs u ON u.id = v.id
  WHERE v.statut_validation = 'EN_ATTENTE'::statut_validation
  ORDER BY u.date_inscription DESC;
END;
$$;

-- 2. Valider ou rejeter un vendeur
CREATE OR REPLACE FUNCTION public.update_statut_vendeur(
  p_id_vendeur uuid,
  p_nouveau_statut text
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  UPDATE public.vendeurs
  SET statut_validation = p_nouveau_statut::statut_validation,
      date_validation = NOW()
  WHERE id = p_id_vendeur;

  -- Créer une notification pour le vendeur
  INSERT INTO public.notifications (id_client, type, titre, message, est_lue, date_creation)
  VALUES (
    p_id_vendeur,
    'SYSTEME'::type_notification,
    CASE
      WHEN p_nouveau_statut = 'VALIDE' THEN 'Votre boutique a été validée !'
      WHEN p_nouveau_statut = 'REJETE' THEN 'Votre inscription a été refusée'
      ELSE 'Statut mis à jour'
    END,
    CASE
      WHEN p_nouveau_statut = 'VALIDE' THEN 'Félicitations ! Votre boutique est maintenant active. Vous pouvez commencer à vendre.'
      WHEN p_nouveau_statut = 'REJETE' THEN 'Votre demande d''inscription a été refusée. Contactez le support pour plus d''informations.'
      ELSE 'Le statut de votre boutique a été mis à jour.'
    END,
    false,
    NOW()
  );
END;
$$;

COMMENT ON FUNCTION public.get_vendeurs_en_attente() IS 'Récupère la liste des vendeurs en attente de validation';
COMMENT ON FUNCTION public.update_statut_vendeur(uuid, text) IS 'Valide ou rejette un vendeur et envoie une notification';

-- ============================================================================
-- Fin de la migration
-- ============================================================================
