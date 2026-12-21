# Projet Oracle : contrat d'équipe
P1 : DAMI Sara (administration et sécurité)
P2 : NAJIM Fatima (données et performance)

## Noms communs
- Schéma : BOUTIQUE (sans connexion) ; tablespace : BOUTIQUE_DATA
- Tables : CLIENTS, CATEGORIES, PRODUITS, COMMANDES, LIGNES_COMMANDE
- Vues : V_CLIENTS_ANON, V_COMMANDES, V_VENTES
- Rôles : ROLE_OPERATEUR, ROLE_REPORTING
- Comptes : TEST_OPERATEUR, TEST_REPORTING
- Toute modification du schéma est annoncée à l'autre avant fusion.

## Environnement P1
VM Oracle Linux (VirtualBox), Oracle AI Database 26ai Free (23.26), CDB FREE, PDB FREEPDB1, service freepdb1.
Fichiers de données : /opt/oracle/oradata/FREE/FREEPDB1/

## Exécution
Dossier : /opt/oracle/projet. En SYSDBA : ALTER SESSION SET CONTAINER = FREEPDB1; puis @00_master.sql
00_reset.sql (suppression) n'est jamais lancé automatiquement.
Mots de passe fournis : valeurs de laboratoire uniquement.
