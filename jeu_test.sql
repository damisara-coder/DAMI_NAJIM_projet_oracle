-- Petit jeu provisoire, à remplacer par 02_chargement.sql (P2)
INSERT INTO boutique.categories VALUES (1, 'Informatique');
INSERT INTO boutique.clients (nom,email) VALUES ('Client 1','c1@exemple.ma');
INSERT INTO boutique.clients (nom,email) VALUES ('Client 2','c2@exemple.ma');
INSERT INTO boutique.produits (id_categorie,nom,prix) VALUES (1,'Clavier',200);
INSERT INTO boutique.produits (id_categorie,nom,prix) VALUES (1,'Souris',100);
INSERT INTO boutique.commandes (id_client,date_commande,statut) VALUES (1,SYSDATE,'PAYEE');
INSERT INTO boutique.lignes_commande VALUES (1,1,1,200);
COMMIT;
