-- 06_optimisation.sql : index retenus et requetes finales (relancable)
ALTER SESSION SET CURRENT_SCHEMA = boutique;
BEGIN
  FOR i IN (SELECT index_name FROM dba_indexes WHERE owner = 'BOUTIQUE'
            AND index_name IN ('IDX_CMD_CLIENT_DATE','IDX_CMD_DATE_STATUT')) LOOP
    EXECUTE IMMEDIATE 'DROP INDEX boutique.' || i.index_name;
  END LOOP;
END;
/
-- R1 : egalite (id_client), puis plage et tri (date), puis departage (id)
CREATE INDEX idx_cmd_client_date ON commandes (id_client, date_commande, id_commande);
-- R2 (1 mois) et R3 : filtre sur la periode et le statut
CREATE INDEX idx_cmd_date_statut ON commandes (date_commande, statut, id_commande);

VARIABLE date_debut VARCHAR2(10)
VARIABLE date_fin VARCHAR2(10)
VARIABLE id_client NUMBER
EXEC :date_debut := '2025-01-01'; :date_fin := '2026-01-01'; :id_client := 1;
-- R1 reecrite
WITH dernieres AS (
  SELECT id_commande, date_commande, statut FROM commandes
  WHERE id_client = :id_client
    AND date_commande >= TO_DATE(:date_debut,'YYYY-MM-DD')
    AND date_commande <  TO_DATE(:date_fin,'YYYY-MM-DD')
  ORDER BY date_commande DESC, id_commande DESC
  FETCH FIRST 20 ROWS ONLY)
SELECT d.id_commande, d.date_commande, d.statut,
       SUM(l.quantite * l.prix_unitaire) montant
FROM dernieres d JOIN lignes_commande l ON l.id_commande = d.id_commande
GROUP BY d.id_commande, d.date_commande, d.statut
ORDER BY d.date_commande DESC, d.id_commande DESC;
-- R2
SELECT TRUNC(c.date_commande,'MM') mois, p.id_categorie,
       SUM(l.quantite * l.prix_unitaire) montant
FROM commandes c
JOIN lignes_commande l ON l.id_commande = c.id_commande
JOIN produits p ON p.id_produit = l.id_produit
WHERE c.statut <> 'ANNULEE'
  AND c.date_commande >= TO_DATE(:date_debut,'YYYY-MM-DD')
  AND c.date_commande <  TO_DATE(:date_fin,'YYYY-MM-DD')
GROUP BY TRUNC(c.date_commande,'MM'), p.id_categorie
ORDER BY 1, 2;
EXEC :date_debut := '2025-10-01';
-- R3
SELECT l.id_produit, SUM(l.quantite) quantite_totale
FROM commandes c JOIN lignes_commande l ON l.id_commande = c.id_commande
WHERE c.statut <> 'ANNULEE'
  AND c.date_commande >= TO_DATE(:date_debut,'YYYY-MM-DD')
  AND c.date_commande <  TO_DATE(:date_fin,'YYYY-MM-DD')
GROUP BY l.id_produit
ORDER BY quantite_totale DESC, l.id_produit
FETCH FIRST 10 ROWS ONLY;
ALTER SESSION SET CURRENT_SCHEMA = sys;
