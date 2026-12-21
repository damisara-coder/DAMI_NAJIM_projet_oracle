-- Incident : suppression des commandes d'une période. Usage : @04d_incident.sql 2026-12-01 2027-01-01
-- Essai à blanc : le mois en cours. Scénario final : 2025-03-01 2025-04-01
SET VERIFY OFF
SPOOL resultats/incident.log
COLUMN t1 NEW_VALUE t1_val
SELECT TO_CHAR(SYSTIMESTAMP,'YYYY-MM-DD HH24:MI:SS') AS t1 FROM dual;
DELETE FROM boutique.lignes_commande WHERE id_commande IN (SELECT id_commande FROM boutique.commandes WHERE date_commande >= TO_DATE('&1','YYYY-MM-DD') AND date_commande < TO_DATE('&2','YYYY-MM-DD'));
DELETE FROM boutique.commandes WHERE date_commande >= TO_DATE('&1','YYYY-MM-DD') AND date_commande < TO_DATE('&2','YYYY-MM-DD');
COMMIT;
SELECT COUNT(1) AS commandes_apres_incident FROM boutique.commandes;
-- Requête dans le passé (undo) : prouve que les lignes supprimées étaient encore lisibles
SELECT COUNT(1) AS commandes_juste_avant_incident FROM boutique.commandes AS OF TIMESTAMP TO_TIMESTAMP('&t1_val','YYYY-MM-DD HH24:MI:SS');
SPOOL OFF
