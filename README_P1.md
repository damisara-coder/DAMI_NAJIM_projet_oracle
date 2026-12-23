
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
