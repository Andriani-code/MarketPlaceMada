-- ============================================================================
-- MIGRATION: Corriger le trigger handle_new_user()
--
-- Cause racine identifiée : le trigger insère dans date_inscription alors que
-- la colonne peut être absente sur les bases créées avant cette migration.
-- Sans cette colonne, l'inscription Supabase échoue avec
-- "Database error saving new user".
-- ============================================================================

ALTER TABLE public.utilisateurs
  ADD COLUMN IF NOT EXISTS date_inscription timestamp with time zone DEFAULT now();

CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  _role text;
  _telephone text;
  _adresse text;
  _nom_boutique text;
  _description text;
BEGIN
  _role := COALESCE(NEW.raw_user_meta_data->>'role', 'CLIENT');
  _telephone := NULLIF(NEW.raw_user_meta_data->>'telephone', '');
  _adresse := NULLIF(NEW.raw_user_meta_data->>'adresse', '');

  INSERT INTO public.utilisateurs (
    id,
    nom,
    prenom,
    telephone,
    adresse,
    role,
    est_actif,
    date_inscription
  ) VALUES (
    NEW.id,
    COALESCE(NEW.raw_user_meta_data->>'nom', ''),
    COALESCE(NEW.raw_user_meta_data->>'prenom', ''),
    _telephone,
    _adresse,
    _role::role_utilisateur,
    TRUE,
    NOW()
  );

  IF _role = 'VENDEUR' THEN
    _nom_boutique := COALESCE(
      NULLIF(NEW.raw_user_meta_data->>'nom_boutique', ''),
      'Boutique de '
        || COALESCE(NEW.raw_user_meta_data->>'prenom', '')
        || ' '
        || COALESCE(NEW.raw_user_meta_data->>'nom', '')
    );
    _description := NULLIF(NEW.raw_user_meta_data->>'description', '');

    INSERT INTO public.vendeurs (
      id,
      nom_boutique,
      description,
      statut_validation
    ) VALUES (
      NEW.id,
      _nom_boutique,
      _description,
      'EN_ATTENTE'::statut_validation
    );
  END IF;

  RETURN NEW;
EXCEPTION
  WHEN unique_violation THEN
    RAISE LOG 'handle_new_user: profil déjà existant pour %', NEW.id;
    RETURN NEW;
  WHEN OTHERS THEN
    RAISE LOG 'handle_new_user failed for user %: %', NEW.id, SQLERRM;
    RAISE;
END;
$$;

DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION public.handle_new_user();

COMMENT ON FUNCTION public.handle_new_user IS
  'Trigger : crée automatiquement le profil utilisateur (et vendeur si rôle VENDEUR) après inscription';
