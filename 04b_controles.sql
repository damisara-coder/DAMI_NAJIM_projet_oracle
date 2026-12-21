-- Contrôles d'intégrité. Usage : @04b_controles.sql etiquette
-- Produit resultats/controles_<etiquette>.log
-- La ligne SUM contient le signe de multiplication : ne pas la retaper, lancer le fichier tel quel.
SET VERIFY OFF
SET PAGESIZE 100
SET LINESIZE 150
SPOOL resultats/controles_&1..log
PROMPT === Controles : &1 ===
SELECT TO_CHAR(SYSTIMESTAMP,'YYYY-MM-DD HH24:MI:SS') AS heure FROM dual;
SELECT 'clients' AS table_nom, COUNT(1) AS nb FROM boutique.clients
UNION ALL SELECT 'categories', COUNT(1) FROM boutique.categories
UNION ALL SELECT 'produits', COUNT(1) FROM boutique.produits
UNION ALL SELECT 'commandes', COUNT(1) FROM boutique.commandes
UNION ALL SELECT 'lignes_commande', COUNT(1) FROM boutique.lignes_commande;
SELECT TO_CHAR(c.date_commande,'YYYY-MM') AS mois, SUM(l.quantite * l.prix_unitaire) AS total FROM boutique.commandes c JOIN boutique.lignes_commande l ON l.id_commande = c.id_commande GROUP BY TO_CHAR(c.date_commande,'YYYY-MM') ORDER BY 1;
SELECT COUNT(1) AS lignes_orphelines FROM boutique.lignes_commande l WHERE NOT EXISTS (SELECT 1 FROM boutique.commandes c WHERE c.id_commande = l.id_commande);
SELECT COUNT(1) AS contraintes_non_valides FROM dba_constraints WHERE owner = 'BOUTIQUE' AND (status <> 'ENABLED' OR validated <> 'VALIDATED');
SPOOL OFF
