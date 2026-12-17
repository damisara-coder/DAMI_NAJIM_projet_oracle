CREATE VIEW boutique.v_clients_anon AS
  SELECT id_client, ville, STANDARD_HASH(email,'SHA256') AS email_hache FROM boutique.clients;
CREATE VIEW boutique.v_commandes AS
  SELECT id_commande, id_client, date_commande, statut FROM boutique.commandes;
CREATE VIEW boutique.v_ventes AS
  SELECT c.id_commande, c.date_commande, c.statut, l.id_produit, p.id_categorie,
         l.quantite, l.prix_unitaire
  FROM boutique.commandes c
  JOIN boutique.lignes_commande l ON l.id_commande = c.id_commande
  JOIN boutique.produits p ON p.id_produit = l.id_produit;

CREATE ROLE role_operateur;
CREATE ROLE role_reporting;
GRANT CREATE SESSION TO role_operateur, role_reporting;
GRANT SELECT ON boutique.clients TO role_operateur;
GRANT SELECT ON boutique.produits TO role_operateur;
GRANT SELECT, INSERT ON boutique.commandes TO role_operateur;
GRANT SELECT, INSERT ON boutique.lignes_commande TO role_operateur;
GRANT UPDATE (statut) ON boutique.commandes TO role_operateur;
GRANT SELECT ON boutique.v_clients_anon TO role_reporting;
GRANT SELECT ON boutique.v_commandes TO role_reporting;
GRANT SELECT ON boutique.v_ventes TO role_reporting;

CREATE USER test_operateur IDENTIFIED BY "Oper#Projet2026";
CREATE USER test_reporting IDENTIFIED BY "Repo#Projet2026";
GRANT role_operateur TO test_operateur;
GRANT role_reporting TO test_reporting;
