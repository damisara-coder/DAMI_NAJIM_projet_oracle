-- Activité simulée APRÈS la sauvegarde T0 : ces commandes seront perdues par la restauration (RPO)
SET VERIFY OFF
SPOOL resultats/activite_apres_t0.log
INSERT INTO boutique.commandes (id_client, date_commande, statut) SELECT 1, SYSDATE, 'PAYEE' FROM dual CONNECT BY LEVEL <= 5;
INSERT INTO boutique.lignes_commande (id_commande, id_produit, quantite, prix_unitaire) SELECT id_commande, 1, 1, 200 FROM boutique.commandes WHERE id_commande NOT IN (SELECT id_commande FROM boutique.lignes_commande);
COMMIT;
SELECT COUNT(1) AS commandes_apres_activite FROM boutique.commandes;
SPOOL OFF
