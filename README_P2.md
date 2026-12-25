# Partie P2 (NAJIM Fatima) : données et performance

## Prérequis
Oracle Database 19c dans une VM Oracle Linux 8.9, PDB TPPDB, droits SYSDBA,
listener démarré (lsnrctl start).

00_env.sql (à la racine, propre à chaque machine, non versionné) :

    SET DEFINE ON
    DEFINE pdb = TPPDB
    DEFINE datadir = '/chemin/des/fichiers/de/donnees'

## Exécution de ma partie
Depuis le dossier du projet, avec sqlplus / as sysdba :

    @00_env.sql
    ALTER SESSION SET CONTAINER = &pdb;
    @00_reset.sql
    @00_master.sql

Attention : 00_reset.sql supprime le schéma BOUTIQUE et les comptes du projet.
Durée de reconstruction : environ 1 min 15 s.

## Scripts
- 01_schema.sql : tablespace, tables et contraintes
- 02_chargement.sql : données reproductibles (graine 2026), 200 000 commandes
- 06_optimisation.sql : deux index et réécriture de R1
- mesures/ : distributions, empreinte, plans, équivalence, coût des index
- resultats/ : journaux

## Exécution complète du projet
Voir README_P1.md (00_master_final.sql).
