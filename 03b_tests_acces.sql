-- Les erreurs des tests « REFUSE » sont attendues
WHENEVER SQLERROR CONTINUE
SPOOL resultats/tests_acces.log
SET ECHO ON

CONNECT test_operateur/"Oper#Projet2026"@//localhost:1521/freepdb1
VARIABLE v_id NUMBER
-- AUTORISE
INSERT INTO boutique.commandes (id_client,date_commande,statut)
  VALUES (2,SYSDATE,'EN_ATTENTE') RETURNING id_commande INTO :v_id;
INSERT INTO boutique.lignes_commande VALUES (:v_id,2,1,100);
UPDATE boutique.commandes SET statut='PAYEE' WHERE id_commande=:v_id;
ROLLBACK;
-- REFUSE
UPDATE boutique.produits SET prix=1 WHERE id_produit=1;
DELETE FROM boutique.commandes WHERE id_commande=1;
CREATE TABLE interdit (x NUMBER);

CONNECT test_reporting/"Repo#Projet2026"@//localhost:1521/freepdb1
-- AUTORISE
SELECT COUNT(1) FROM boutique.v_ventes;
-- REFUSE
SELECT id_client, nom FROM boutique.clients;
DELETE FROM boutique.v_commandes;

SPOOL OFF

CONNECT / AS SYSDBA
ALTER SESSION SET CONTAINER = FREEPDB1;
SHOW CON_NAME
