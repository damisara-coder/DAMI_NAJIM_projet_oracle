# Projet Oracle : contrat d'équipe
P1 : administration et sécurité. P2 : données et performance.

## Noms communs
- Schéma : BOUTIQUE (sans connexion) ; tablespace : BOUTIQUE_DATA
- Tables : CLIENTS, CATEGORIES, PRODUITS, COMMANDES, LIGNES_COMMANDE
- Vues : V_CLIENTS_ANON, V_COMMANDES, V_VENTES
- Rôles : ROLE_OPERATEUR, ROLE_REPORTING
- Comptes : TEST_OPERATEUR, TEST_REPORTING
- Toute modification du schéma est annoncée à l'autre avant fusion.

## Exécution
Oracle Database Free (conteneur), PDB FREEPDB1. Version exacte : à compléter.
Depuis ce dossier, en SYSTEM : `@00_master.sql`
Attention : le script supprime et recrée BOUTIQUE et les comptes de test.
Mots de passe fournis : valeurs de laboratoire uniquement.
