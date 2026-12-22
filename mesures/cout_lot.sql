INSERT INTO produits (id_produit, id_categorie, nom, prix) VALUES (999999, 1, 'Test', 10);
PROMPT LOT COMMANDES
SET TIMING ON
INSERT INTO commandes (id_commande, id_client, date_commande, statut)
SELECT 1000000 + LEVEL, 1, DATE '2025-06-01', 'PAYEE' FROM dual CONNECT BY LEVEL <= 10000;
SET TIMING OFF
PROMPT LOT LIGNES
SET TIMING ON
INSERT INTO lignes_commande (id_commande, id_produit, quantite, prix_unitaire)
SELECT 1000000 + LEVEL, 999999, 1, 10 FROM dual CONNECT BY LEVEL <= 10000;
SET TIMING OFF
ROLLBACK;
