-- ============================================================================
-- MIGRATION: Activer Realtime + RLS pour les notifications
-- Problème : le stream supabase ne reçoit pas les nouvelles notifications
--            car Realtime n'est pas activé pour la table notifications.
-- Solution : Ajouter la table à la publication supabase_realtime,
--            créer la politique RLS SELECT, et notifier aussi l'artisan
--            lors d'un changement de statut de commande.
-- ============================================================================

-- --------------------------------------------------------------------------
-- 1. RLS : activer et créer la politique SELECT
-- --------------------------------------------------------------------------
ALTER TABLE public.notifications ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Les utilisateurs voient leurs propres notifications" ON public.notifications;
CREATE POLICY "Les utilisateurs voient leurs propres notifications"
  ON public.notifications
  FOR SELECT
  USING (id_client = auth.uid());

-- --------------------------------------------------------------------------
-- 2. Realtime : ajouter la table à la publication
-- --------------------------------------------------------------------------
ALTER PUBLICATION supabase_realtime ADD TABLE public.notifications;

-- --------------------------------------------------------------------------
-- 3. Trigger : notifier l'artisan lors d'un changement de statut commande
--    Le trigger existant notifie déjà id_client. Celui-ci notifie id_artisan.
-- --------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.notification_changement_statut_artisan()
RETURNS trigger AS $$
BEGIN
  IF NEW.statut_commande IS DISTINCT FROM OLD.statut_commande
     AND NEW.id_artisan IS NOT NULL THEN

    INSERT INTO public.notifications (id_client, type, titre, message, reference_type, reference_id, est_lue)
    VALUES (
      NEW.id_artisan,
      'COMMANDE',
      'Commande mise à jour',
      'La commande #' || NEW.id_commande || ' est maintenant : ' || NEW.statut_commande,
      'commande',
      NEW.id_commande,
      false
    );
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

DROP TRIGGER IF EXISTS trg_notification_changement_statut_artisan ON public.commandes;
CREATE TRIGGER trg_notification_changement_statut_artisan
  AFTER UPDATE OF statut_commande
  ON public.commandes
  FOR EACH ROW
  EXECUTE FUNCTION public.notification_changement_statut_artisan();
