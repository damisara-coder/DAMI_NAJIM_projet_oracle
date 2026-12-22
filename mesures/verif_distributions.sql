ALTER SESSION SET CURRENT_SCHEMA = boutique;
SET LINESIZE 150 PAGESIZE 100
SPOOL resultats/distributions.log
SELECT (SELECT COUNT(*) FROM clients) cli, (SELECT COUNT(*) FROM produits) prod,
       (SELECT COUNT(*) FROM commandes) cmd, (SELECT COUNT(*) FROM lignes_commande) lig
FROM dual;
SELECT MIN(date_commande), MAX(date_commande) FROM commandes;
SELECT TO_CHAR(date_commande,'YYYY-MM') mois, COUNT(*) FROM commandes
GROUP BY TO_CHAR(date_commande,'YYYY-MM') ORDER BY 1;
SELECT statut, ROUND(100 * RATIO_TO_REPORT(COUNT(*)) OVER (), 1) pct
FROM commandes GROUP BY statut;
SELECT ROUND(100 * SUM(CASE WHEN rang <= 1000 THEN q END) / SUM(q), 1) pct_top20
FROM (SELECT SUM(quantite) q, ROW_NUMBER() OVER (ORDER BY SUM(quantite) DESC) rang
      FROM lignes_commande GROUP BY id_produit);
SELECT id_client, COUNT(*) FROM commandes GROUP BY id_client
ORDER BY 2 DESC FETCH FIRST 10 ROWS ONLY;
SELECT COUNT(*) client_5000 FROM commandes WHERE id_client = 5000
  AND date_commande >= DATE '2025-01-01' AND date_commande < DATE '2026-01-01';
SPOOL OFF
