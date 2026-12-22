INSERT INTO res_r3 SELECT :cas, :version, q.* FROM (
SELECT /*+ GATHER_PLAN_STATISTICS */ l.id_produit, SUM(l.quantite) quantite_totale
FROM commandes c JOIN lignes_commande l ON l.id_commande = c.id_commande
WHERE c.statut <> 'ANNULEE'
  AND c.date_commande >= TO_DATE(:date_debut,'YYYY-MM-DD')
  AND c.date_commande <  TO_DATE(:date_fin,'YYYY-MM-DD')
GROUP BY l.id_produit
ORDER BY quantite_totale DESC, l.id_produit
FETCH FIRST 10 ROWS ONLY
) q;
