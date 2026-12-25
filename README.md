# Projet Oracle : administration et optimisation

P1 : DAMI Sara (administration et sécurité)
P2 : NAJIM Fatima (données et performance)

## Exécution complète
Créer 00_env.sql (voir les deux README ci-dessous ; la partie P1 demande aussi dpdir),
puis, depuis le dossier du projet :

    sqlplus / as sysdba
    @00_master_final.sql

Attention : le script supprime puis reconstruit le schéma BOUTIQUE.

## Détails
- [README_P1.md](README_P1.md) : administration, récupération et sécurité
- [README_P2.md](README_P2.md) : données et performance

## Noms communs
- Schéma BOUTIQUE (sans connexion), tablespace BOUTIQUE_DATA
- Rôles ROLE_OPERATEUR et ROLE_REPORTING
- Comptes TEST_OPERATEUR et TEST_REPORTING (mots de passe de laboratoire)
