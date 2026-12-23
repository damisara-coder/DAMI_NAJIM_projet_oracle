-- 4.3 Données personnelles
-- Classement des colonnes de CLIENTS
--   Identifiantes : nom, email, telephone, adresse
--   Non identifiantes directement : id_client, ville
WHENEVER SQLERROR CONTINUE
SET ECHO ON
SET LINESIZE 150
COLUMN email_hache FORMAT A64
COLUMN email FORMAT A30
COLUMN parameter FORMAT A40
COLUMN value FORMAT A10
SPOOL resultats/donnees_perso.log
CONNECT test_reporting/"Repo#Projet2026"@//localhost:1521/freepdb1
SELECT id_client, ville, email_hache FROM boutique.v_clients_anon ORDER BY id_client;
SELECT id_client, nom FROM boutique.clients;
CONNECT / AS SYSDBA
ALTER SESSION SET CONTAINER = FREEPDB1;
SELECT c.id_client, c.email, v.email_hache FROM boutique.clients c JOIN boutique.v_clients_anon v ON v.id_client = c.id_client ORDER BY c.id_client;
-- Options de sécurité avancée disponibles ? (ne rien activer sans licence)
SELECT parameter, value FROM v$option WHERE parameter LIKE '%Security%' OR parameter LIKE '%Encrypt%' OR parameter LIKE '%Redact%';
SPOOL OFF
