-- ============================================================================
-- MIGRATION: Tables manquantes
-- Tables ajoutées  : notifications, adresses, favoris_vendeurs
-- Type ENUM ajouté : type_notification
-- ============================================================================

-- --------------------------------------------------------------------------
-- 1. TYPE ENUM : type_notification
--    Correspond aux types utilisés dans NotificationsScreen
--    (order, promo, favorite, vendor)
-- --------------------------------------------------------------------------
DO $$ BEGIN
  CREATE TYPE type_notification AS ENUM (
    'COMMANDE',
    'PROMO',
    'FAVORI',
    'VENDEUR',
    'SYSTEME'
  );
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

-- --------------------------------------------------------------------------
-- 2. SEQUENCES
-- --------------------------------------------------------------------------
CREATE SEQUENCE IF NOT EXISTS public.notifications_id_notification_seq;
CREATE SEQUENCE IF NOT EXISTS public.adresses_id_adresse_seq;
CREATE SEQUENCE IF NOT EXISTS public.favoris_vendeurs_id_favori_vendeur_seq;

-- --------------------------------------------------------------------------
-- 3. TABLE : notifications
--    Stocke les notifications utilisateur (NotificationsScreen)
-- --------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.notifications (
  id_notification  integer              NOT NULL DEFAULT nextval('notifications_id_notification_seq'::regclass),
  id_client        uuid                 NOT NULL,
  type             type_notification    NOT NULL DEFAULT 'SYSTEME',
  titre            text                 NOT NULL,
  message          text                 NOT NULL,
  est_lue          boolean              NOT NULL DEFAULT false,
  reference_type   text,                          -- 'commande', 'produit', 'vendeur'
  reference_id     integer,                        -- id_commande, id_produit, id_vendeur
  lien_action      text,                           -- Chemin de navigation dans l'application (route)
  date_creation    timestamp with time zone NOT NULL DEFAULT now(),

  CONSTRAINT notifications_pkey PRIMARY KEY (id_notification),
  CONSTRAINT notifications_id_client_fkey FOREIGN KEY (id_client) REFERENCES public.utilisateurs(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_notifications_non_lues
  ON public.notifications (id_client, est_lue, date_creation DESC);

CREATE INDEX IF NOT EXISTS idx_notifications_date
  ON public.notifications (id_client, date_creation DESC);

COMMENT ON TABLE  public.notifications IS 'Notifications utilisateur (commandes, promos, favoris, vendeurs)';
COMMENT ON COLUMN public.notifications.reference_type IS 'Type d''entite liee : commande, produit, vendeur';
COMMENT ON COLUMN public.notifications.reference_id   IS 'ID de l''entite liee';
COMMENT ON COLUMN public.notifications.lien_action    IS 'Route de navigation dans l''application';

-- --------------------------------------------------------------------------
-- 4. TABLE : adresses
--    Adresses de livraison multiples par utilisateur
-- --------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.adresses (
  id_adresse       integer              NOT NULL DEFAULT nextval('adresses_id_adresse_seq'::regclass),
  id_client        uuid                 NOT NULL,
  libelle          text                 NOT NULL DEFAULT 'Adresse principale',
  adresse          text                 NOT NULL,
  ville            text                 NOT NULL,
  code_postal      text,
  telephone        text,
  est_principale   boolean              NOT NULL DEFAULT false,
  date_ajout       timestamp with time zone NOT NULL DEFAULT now(),

  CONSTRAINT adresses_pkey PRIMARY KEY (id_adresse),
  CONSTRAINT adresses_id_client_fkey FOREIGN KEY (id_client) REFERENCES public.utilisateurs(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_adresses_client
  ON public.adresses (id_client, est_principale DESC);

-- Fonction : garantir une seule adresse principale par client
CREATE OR REPLACE FUNCTION public.unique_adresse_principale()
RETURNS trigger AS $$
BEGIN
  IF NEW.est_principale THEN
    UPDATE public.adresses
       SET est_principale = false
     WHERE id_client = NEW.id_client
       AND id_adresse <> COALESCE(NEW.id_adresse, 0);
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_unique_adresse_principale ON public.adresses;
CREATE TRIGGER trg_unique_adresse_principale
  AFTER INSERT OR UPDATE OF est_principale
  ON public.adresses
  FOR EACH ROW
  WHEN (NEW.est_principale = true)
  EXECUTE FUNCTION public.unique_adresse_principale();

COMMENT ON TABLE  public.adresses IS 'Adresses de livraison des utilisateurs (plusieurs par client)';
COMMENT ON COLUMN public.adresses.libelle        IS 'Libelle (ex: Adresse principale, Bureau, Domicile)';
COMMENT ON COLUMN public.adresses.est_principale IS 'Adresse utilisee par defaut pour les commandes';

-- --------------------------------------------------------------------------
-- 5. TABLE : favoris_vendeurs
--    Permet aux clients de suivre leurs vendeurs preferes
--    (onglet "Artisans / Vendeurs" de FavoritesScreen)
-- --------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.favoris_vendeurs (
  id_favori_vendeur integer              NOT NULL DEFAULT nextval('favoris_vendeurs_id_favori_vendeur_seq'::regclass),
  id_client         uuid                 NOT NULL,
  id_vendeur        uuid                 NOT NULL,
  date_ajout        timestamp with time zone NOT NULL DEFAULT now(),

  CONSTRAINT favoris_vendeurs_pkey PRIMARY KEY (id_favori_vendeur),
  CONSTRAINT favoris_vendeurs_id_client_fkey FOREIGN KEY (id_client) REFERENCES public.utilisateurs(id) ON DELETE CASCADE,
  CONSTRAINT favoris_vendeurs_id_vendeur_fkey FOREIGN KEY (id_vendeur) REFERENCES public.vendeurs(id) ON DELETE CASCADE,
  CONSTRAINT favoris_vendeurs_unique UNIQUE (id_client, id_vendeur)
);

CREATE INDEX IF NOT EXISTS idx_favoris_vendeurs_client
  ON public.favoris_vendeurs (id_client, date_ajout DESC);

COMMENT ON TABLE public.favoris_vendeurs IS 'Vendeurs favoris des clients (suivi d''artisans)';

-- ============================================================================
-- Fin de la migration
-- ============================================================================
