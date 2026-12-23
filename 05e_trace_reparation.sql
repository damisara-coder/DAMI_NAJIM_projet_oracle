-- 4.2 Trace d'audit, puis réparation fine par requête AS OF TIMESTAMP
-- Attendre environ 1 minute après 05d (écriture de la trace). Nécessite &t1_val défini par 05d,
-- sinon SQL*Plus le demande : saisir l'heure T1 lue dans resultats/incident_audite.log
WHENEVER SQLERROR CONTINUE
SET VERIFY OFF
SET LINESIZE 220
SET PAGESIZE 100
COLUMN heure FORMAT A19
COLUMN dbusername FORMAT A12
COLUMN os_username FORMAT A12
COLUMN userhost FORMAT A24
COLUMN client_program_name FORMAT A22
COLUMN action_name FORMAT A8
COLUMN object_name FORMAT A16
COLUMN sql_text FORMAT A80 WORD_WRAPPED
SPOOL resultats/trace_audit.log
PROMPT --- Qui a supprime ou modifie quoi
SELECT TO_CHAR(event_timestamp,'YYYY-MM-DD HH24:MI:SS') AS heure, dbusername, os_username, userhost, client_program_name, action_name, object_name, sql_text FROM unified_audit_trail WHERE object_schema = 'BOUTIQUE' AND action_name IN ('DELETE','UPDATE') ORDER BY event_timestamp;
PROMPT --- Echecs de connexion
SELECT TO_CHAR(event_timestamp,'YYYY-MM-DD HH24:MI:SS') AS heure, dbusername, userhost, return_code FROM unified_audit_trail WHERE action_name = 'LOGON' AND return_code <> 0 ORDER BY event_timestamp;
PROMPT --- Reparation fine : reinsertion depuis l'etat de T1 (undo), sans restaurer tout le schema
INSERT INTO boutique.commandes (id_commande, id_client, date_commande, statut) SELECT id_commande, id_client, date_commande, statut FROM boutique.commandes AS OF TIMESTAMP TO_TIMESTAMP('&t1_val','YYYY-MM-DD HH24:MI:SS') WHERE id_commande NOT IN (SELECT id_commande FROM boutique.commandes);
INSERT INTO boutique.lignes_commande (id_commande, id_produit, quantite, prix_unitaire) SELECT id_commande, id_produit, quantite, prix_unitaire FROM boutique.lignes_commande AS OF TIMESTAMP TO_TIMESTAMP('&t1_val','YYYY-MM-DD HH24:MI:SS') WHERE (id_commande, id_produit) NOT IN (SELECT id_commande, id_produit FROM boutique.lignes_commande);
COMMIT;
SELECT COUNT(1) AS commandes_apres_reparation FROM boutique.commandes;
SELECT COUNT(1) AS lignes_apres_reparation FROM boutique.lignes_commande;
SPOOL OFF
