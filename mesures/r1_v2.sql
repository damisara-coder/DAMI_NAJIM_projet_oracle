WITH dernieres AS (
  SELECT id_commande, date_commande, statut FROM commandes
  WHERE id_client = :id_client
    AND date_commande >= TO_DATE(:date_debut,'YYYY-MM-DD')
    AND date_commande <  TO_DATE(:date_fin,'YYYY-MM-DD')
  ORDER BY date_commande DESC, id_commande DESC
  FETCH FIRST 20 ROWS ONLY)
SELECT /*+ GATHER_PLAN_STATISTICS */ d.id_commande, d.date_commande, d.statut,
       SUM(l.quantite * l.prix_unitaire) montant
FROM dernieres d JOIN lignes_commande l ON l.id_commande = d.id_commande
GROUP BY d.id_commande, d.date_commande, d.statut
ORDER BY d.date_commande DESC, d.id_commande DESC;
SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR(NULL, NULL, 'ALLSTATS LAST'));
