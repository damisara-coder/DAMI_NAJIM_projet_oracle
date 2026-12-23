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

## Partie P1 (DAMI Sara) : administration et sécurité

Prérequis : Oracle AI Database 26ai Free (23.26) dans une VM Oracle Linux, PDB FREEPDB1.
Les chemins et la PDB sont dans 00_env.sql (à adapter à chaque machine).

Exécution complète depuis le dossier du projet :
- sqlplus / as sysdba
- @00_master_final.sql
Le script supprime puis reconstruit BOUTIQUE, les comptes de test, le profil et les politiques d'audit.

Scripts de P1 : 03_acces (vues, rôles, comptes), 03b (tests d'accès), 03c (relevés de stockage),
04a et 04_recuperation (sauvegarde Data Pump, incident, restauration, RTO et RPO),
05a à 05h puis 05_securite (profil, audit, verrouillage, rejeu de l'incident, coût, données personnelles, injection SQL).
Journaux dans resultats/.

Mots de passe : valeurs de laboratoire, à ne pas réutiliser.
Particularité : 05_securite laisse 5 commandes de test datées du jour (réparation par AS OF TIMESTAMP);
elles ne concernent pas les mesures de 2024 et 2025.
Durée de l'exécution complète : à compléter après mesure.
