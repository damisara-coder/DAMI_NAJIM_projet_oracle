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

## Execution (Oracle 19c)
1. Creer 00_env.sql avec DEFINE pdb et DEFINE datadir (chemin entre apostrophes).
2. Demarrer le listener (lsnrctl start) et ouvrir la PDB.
3. sqlplus / as sysdba, puis @00_env.sql et ALTER SESSION SET CONTAINER = &pdb;
4. Pour reconstruire : @00_reset.sql (supprime le schema), puis @00_master.sql
Duree de reconstruction : environ 1 min 15 s.
