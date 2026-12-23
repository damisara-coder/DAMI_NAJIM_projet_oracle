-- 4.2 Coût de l'audit : traces produites par 10 000 lignes de commande
-- L'insertion est annulée (ROLLBACK) mais les traces d'audit restent
WHENEVER SQLERROR CONTINUE
SET VERIFY OFF
SET TIMING ON
SET SERVEROUTPUT ON
SPOOL resultats/cout_audit.log
CREATE AUDIT POLICY pol_insert_lignes ACTIONS INSERT ON boutique.lignes_commande;
AUDIT POLICY pol_insert_lignes;
COLUMN avant NEW_VALUE v_avant
SELECT COUNT(1) AS avant FROM unified_audit_trail WHERE action_name = 'INSERT' AND object_name = 'LIGNES_COMMANDE';
CONNECT tp_gestion/"TpGestion2026"@//localhost:1521/freepdb1
INSERT INTO boutique.commandes (id_client, date_commande, statut) SELECT 1, DATE '2026-01-15', 'PAYEE' FROM dual CONNECT BY LEVEL <= 10000;
PROMPT --- (a) 10 000 lignes en UNE seule instruction
INSERT INTO boutique.lignes_commande (id_commande, id_produit, quantite, prix_unitaire) SELECT id_commande, 1, 1, 200 FROM boutique.commandes WHERE date_commande = DATE '2026-01-15';
PROMPT --- (b) 10 000 lignes, une instruction par ligne
BEGIN FOR r IN (SELECT id_commande FROM boutique.commandes WHERE date_commande = DATE '2026-01-15') LOOP INSERT INTO boutique.lignes_commande (id_commande, id_produit, quantite, prix_unitaire) VALUES (r.id_commande, 2, 1, 100); END LOOP; END;
/
ROLLBACK;
CONNECT / AS SYSDBA
ALTER SESSION SET CONTAINER = FREEPDB1;
NOAUDIT POLICY pol_insert_lignes;
HOST sleep 60
SELECT COUNT(1) - &v_avant AS traces_produites FROM unified_audit_trail WHERE action_name = 'INSERT' AND object_name = 'LIGNES_COMMANDE';
SET TIMING OFF
SPOOL OFF
