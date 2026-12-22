ALTER SESSION SET CURRENT_SCHEMA = boutique;
SET LINESIZE 150 PAGESIZE 100 VERIFY OFF
SPOOL resultats/equivalence.log
VARIABLE date_debut VARCHAR2(10)
VARIABLE date_fin VARCHAR2(10)
VARIABLE id_client NUMBER
VARIABLE cas VARCHAR2(10)
VARIABLE version VARCHAR2(2)
CREATE TABLE res_r1 (cas VARCHAR2(10), version VARCHAR2(2), id_commande NUMBER,
  date_commande DATE, statut VARCHAR2(12), montant NUMBER);
CREATE TABLE res_r2 (cas VARCHAR2(10), version VARCHAR2(2), mois DATE,
  id_categorie NUMBER, montant NUMBER);
CREATE TABLE res_r3 (cas VARCHAR2(10), version VARCHAR2(2), id_produit NUMBER,
  quantite_totale NUMBER);

-- AVANT : index ignores, requetes d'origine
ALTER INDEX idx_cmd_client_date INVISIBLE;
CREATE INDEX idx_cmd_date_statut ON commandes (date_commande, statut, id_commande) INVISIBLE;
EXEC :version := 'AV'; :date_debut := '2025-01-01'; :date_fin := '2026-01-01'; :id_client := 1; :cas := 'gros';
@mesures/eq_r1.sql
EXEC :id_client := 5000; :cas := 'typique';
@mesures/eq_r1.sql
@mesures/eq_r2r3.sql

-- APRES : index actifs, R1 reecrite
ALTER INDEX idx_cmd_client_date VISIBLE;
ALTER INDEX idx_cmd_date_statut VISIBLE;
EXEC :version := 'AP'; :date_debut := '2025-01-01'; :date_fin := '2026-01-01'; :id_client := 1; :cas := 'gros';
@mesures/eq_r1v2.sql
EXEC :id_client := 5000; :cas := 'typique';
@mesures/eq_r1v2.sql
@mesures/eq_r2r3.sql

SELECT 'R1' req, cas, version, COUNT(*) lignes FROM res_r1 GROUP BY cas, version
UNION ALL SELECT 'R2', cas, version, COUNT(*) FROM res_r2 GROUP BY cas, version
UNION ALL SELECT 'R3', cas, version, COUNT(*) FROM res_r3 GROUP BY cas, version
ORDER BY 1, 2, 3;

SELECT 'R1' req, COUNT(*) differences FROM (
 (SELECT cas,id_commande,date_commande,statut,montant FROM res_r1 WHERE version='AV'
  MINUS SELECT cas,id_commande,date_commande,statut,montant FROM res_r1 WHERE version='AP')
 UNION ALL
 (SELECT cas,id_commande,date_commande,statut,montant FROM res_r1 WHERE version='AP'
  MINUS SELECT cas,id_commande,date_commande,statut,montant FROM res_r1 WHERE version='AV'));
SELECT 'R2' req, COUNT(*) differences FROM (
 (SELECT cas,mois,id_categorie,montant FROM res_r2 WHERE version='AV'
  MINUS SELECT cas,mois,id_categorie,montant FROM res_r2 WHERE version='AP')
 UNION ALL
 (SELECT cas,mois,id_categorie,montant FROM res_r2 WHERE version='AP'
  MINUS SELECT cas,mois,id_categorie,montant FROM res_r2 WHERE version='AV'));
SELECT 'R3' req, COUNT(*) differences FROM (
 (SELECT cas,id_produit,quantite_totale FROM res_r3 WHERE version='AV'
  MINUS SELECT cas,id_produit,quantite_totale FROM res_r3 WHERE version='AP')
 UNION ALL
 (SELECT cas,id_produit,quantite_totale FROM res_r3 WHERE version='AP'
  MINUS SELECT cas,id_produit,quantite_totale FROM res_r3 WHERE version='AV'));

DROP TABLE res_r1 PURGE;
DROP TABLE res_r2 PURGE;
DROP TABLE res_r3 PURGE;
SPOOL OFF
