SPOOL resultats/tests_contraintes.log
SET ECHO ON
UPDATE boutique.produits SET prix = 0 WHERE id_produit = 1;
UPDATE boutique.commandes SET statut = 'X' WHERE id_commande = 1;
UPDATE boutique.clients SET email = 'client2@exemple.ma' WHERE id_client = 1;
UPDATE boutique.commandes SET id_client = 999999 WHERE id_commande = 1;
ROLLBACK;
SET ECHO OFF
SPOOL OFF
