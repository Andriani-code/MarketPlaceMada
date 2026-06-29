-- ============================================================================
-- Ajout du compte test pour la connexion depuis l'application Flutter
-- ============================================================================

INSERT INTO auth.users (id, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_sent_at)
SELECT
  gen_random_uuid(),
  'test@marketplacemada.mg',
  extensions.crypt('test123456', extensions.gen_salt('bf')),
  now(),
  '{"provider":"email","providers":["email"]}',
  '{}',
  now(),
  now(),
  now()
WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email = 'test@marketplacemada.mg');

-- Créer l'utilisateur associé dans public.utilisateurs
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
