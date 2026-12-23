-- 4.1 Comptes, profil PROFIL_APPLI, propriétaire, PUBLIC (SYSDBA dans FREEPDB1)
WHENEVER SQLERROR CONTINUE
SET LINESIZE 150
SET PAGESIZE 100
COLUMN username FORMAT A20
COLUMN profile FORMAT A15
COLUMN account_status FORMAT A20
COLUMN authentication_type FORMAT A12
COLUMN resource_name FORMAT A28
COLUMN limit FORMAT A30
COLUMN table_name FORMAT A25
COLUMN grantee FORMAT A18
COLUMN privilege FORMAT A25
SPOOL resultats/securite_comptes.log
-- Compte de gestion aux droits étendus, utilisé pour rejouer l'incident et auditer ses actions
CREATE USER tp_gestion IDENTIFIED BY "TpGestion2026";
GRANT CREATE SESSION TO tp_gestion;
GRANT SELECT, INSERT, UPDATE, DELETE ON boutique.commandes TO tp_gestion;
GRANT SELECT, INSERT, UPDATE, DELETE ON boutique.lignes_commande TO tp_gestion;
GRANT SELECT, UPDATE ON boutique.produits TO tp_gestion;
CREATE PROFILE profil_appli LIMIT FAILED_LOGIN_ATTEMPTS 5 PASSWORD_LOCK_TIME 1/24 PASSWORD_LIFE_TIME 90 PASSWORD_GRACE_TIME 7 PASSWORD_VERIFY_FUNCTION ora12c_verify_function;
ALTER USER test_operateur PROFILE profil_appli;
ALTER USER test_reporting PROFILE profil_appli;
ALTER USER tp_gestion PROFILE profil_appli;
PROMPT --- Limites du profil
SELECT resource_name, limit FROM dba_profiles WHERE profile = 'PROFIL_APPLI' AND resource_name IN ('FAILED_LOGIN_ATTEMPTS','PASSWORD_LOCK_TIME','PASSWORD_LIFE_TIME','PASSWORD_GRACE_TIME','PASSWORD_VERIFY_FUNCTION') ORDER BY resource_name;
PROMPT --- Comptes du projet
SELECT username, profile, account_status FROM dba_users WHERE username IN ('BOUTIQUE','TEST_OPERATEUR','TEST_REPORTING','TP_GESTION') ORDER BY username;
PROMPT --- Proprietaire sans authentification
SELECT username, authentication_type, account_status FROM dba_users WHERE username = 'BOUTIQUE';
PROMPT --- Comptes ouverts (hors comptes Oracle)
SELECT username, account_status, profile FROM dba_users WHERE oracle_maintained = 'N' AND account_status = 'OPEN' ORDER BY username;
PROMPT --- Privileges de PUBLIC sur les objets BOUTIQUE
SELECT grantee, table_name, privilege FROM dba_tab_privs WHERE grantee = 'PUBLIC' AND owner = 'BOUTIQUE';
PROMPT --- Privileges systeme des roles et du compte de gestion
SELECT grantee, privilege FROM dba_sys_privs WHERE grantee IN ('ROLE_OPERATEUR','ROLE_REPORTING','TP_GESTION') ORDER BY grantee;
SPOOL OFF
