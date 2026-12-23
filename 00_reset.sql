-- ATTENTION : supprime BOUTIQUE, les comptes, le profil et les politiques d'audit du projet.
-- Ne pas lancer avant le rendu sans raison.
WHENEVER SQLERROR CONTINUE
NOAUDIT POLICY pol_suppressions;
NOAUDIT POLICY pol_prix;
NOAUDIT POLICY pol_echecs_connexion;
NOAUDIT POLICY pol_insert_lignes;
DROP AUDIT POLICY pol_suppressions;
DROP AUDIT POLICY pol_prix;
DROP AUDIT POLICY pol_echecs_connexion;
DROP AUDIT POLICY pol_insert_lignes;
DROP USER test_operateur CASCADE;
DROP USER test_reporting CASCADE;
DROP USER tp_gestion CASCADE;
DROP USER tp_backup CASCADE;
DROP ROLE role_operateur;
DROP ROLE role_reporting;
DROP PROFILE profil_appli;
DROP USER boutique CASCADE;
DROP TABLESPACE boutique_data INCLUDING CONTENTS AND DATAFILES;
