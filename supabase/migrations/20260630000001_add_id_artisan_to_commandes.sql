-- ============================================================================
-- MIGRATION: Ajout de id_artisan dans la table commandes
-- Chaque commande est liée à un seul artisan (vendeur)
-- ============================================================================

ALTER TABLE public.commandes
  ADD COLUMN IF NOT EXISTS id_artisan uuid REFERENCES public.vendeurs(id);

COMMENT ON COLUMN public.commandes.id_artisan IS 'Artisan (vendeur) associé à cette commande – un seul artisan par commande';
