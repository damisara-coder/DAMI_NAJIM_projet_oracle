SELECT /*+ GATHER_PLAN_STATISTICS */ TRUNC(c.date_commande,'MM') mois, p.id_categorie,
       SUM(l.quantite * l.prix_unitaire) montant
FROM commandes c
JOIN lignes_commande l ON l.id_commande = c.id_commande
JOIN produits p ON p.id_produit = l.id_produit
WHERE c.statut <> 'ANNULEE'
  AND c.date_commande >= TO_DATE(:date_debut,'YYYY-MM-DD')
  AND c.date_commande <  TO_DATE(:date_fin,'YYYY-MM-DD')
GROUP BY TRUNC(c.date_commande,'MM'), p.id_categorie
ORDER BY 1, 2;
SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR(NULL, NULL, 'ALLSTATS LAST'));
