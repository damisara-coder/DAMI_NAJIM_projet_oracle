-- 4.2 Rejeu de l'incident avec l'audit actif, par le compte TP_GESTION
WHENEVER SQLERROR CONTINUE
SET VERIFY OFF
SET ECHO ON
SPOOL resultats/incident_audite.log
CONNECT tp_gestion/"TpGestion2026"@//localhost:1521/freepdb1
INSERT INTO boutique.commandes (id_client, date_commande, statut) SELECT 1, SYSDATE, 'PAYEE' FROM dual CONNECT BY LEVEL <= 5;
INSERT INTO boutique.lignes_commande (id_commande, id_produit, quantite, prix_unitaire) SELECT id_commande, 1, 1, 200 FROM boutique.commandes WHERE id_commande NOT IN (SELECT id_commande FROM boutique.lignes_commande);
COMMIT;
SELECT COUNT(1) AS commandes_avant_incident FROM boutique.commandes;
COLUMN t1 NEW_VALUE t1_val
SELECT TO_CHAR(SYSTIMESTAMP,'YYYY-MM-DD HH24:MI:SS') AS t1 FROM dual;
DELETE FROM boutique.lignes_commande WHERE id_commande IN (SELECT id_commande FROM boutique.commandes WHERE date_commande >= TRUNC(SYSDATE,'MM') AND date_commande < ADD_MONTHS(TRUNC(SYSDATE,'MM'),1));
DELETE FROM boutique.commandes WHERE date_commande >= TRUNC(SYSDATE,'MM') AND date_commande < ADD_MONTHS(TRUNC(SYSDATE,'MM'),1);
COMMIT;
-- Modification de prix, puis remise en l'état, pour la politique pol_prix
UPDATE boutique.produits SET prix = prix + 1 WHERE id_produit = 1;
COMMIT;
UPDATE boutique.produits SET prix = prix - 1 WHERE id_produit = 1;
COMMIT;
SELECT COUNT(1) AS commandes_apres_incident FROM boutique.commandes;
CONNECT / AS SYSDBA
ALTER SESSION SET CONTAINER = FREEPDB1;
SHOW CON_NAME
SPOOL OFF
