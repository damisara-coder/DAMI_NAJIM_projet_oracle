SELECT /*+ GATHER_PLAN_STATISTICS */ c.id_commande, c.date_commande, c.statut,
       SUM(l.quantite * l.prix_unitaire) montant
FROM commandes c JOIN lignes_commande l ON l.id_commande = c.id_commande
WHERE c.id_client = :id_client
  AND c.date_commande >= TO_DATE(:date_debut,'YYYY-MM-DD')
  AND c.date_commande <  TO_DATE(:date_fin,'YYYY-MM-DD')
GROUP BY c.id_commande, c.date_commande, c.statut
ORDER BY c.date_commande DESC, c.id_commande DESC
FETCH FIRST 20 ROWS ONLY;
SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR(NULL, NULL, 'ALLSTATS LAST'));
