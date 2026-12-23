-- Script maître final : reconstruit TOUT à zéro puis rejoue le projet dans l'ordre.
-- Usage : sqlplus / as sysdba, puis @00_master_final.sql (depuis le dossier du projet)
-- ATTENTION : supprime BOUTIQUE, les comptes, le profil et les politiques d'audit du projet.
-- 00_env.sql donne la PDB et les dossiers propres à la machine.
SET TIMING ON
WHENEVER SQLERROR CONTINUE
@00_env.sql
ALTER SESSION SET CONTAINER = &pdb;
HOST mkdir -p &dpdir
SELECT TO_CHAR(SYSTIMESTAMP,'YYYY-MM-DD HH24:MI:SS') AS debut_master FROM dual;
@00_reset.sql
-- Construction : on s'arrête à la première erreur
WHENEVER SQLERROR EXIT FAILURE
@01_schema.sql
@02_chargement.sql
@mesures/empreinte.sql apres_chargement
@03_acces.sql
@03b_tests_acces.sql
@03c_releves_stockage.sql apres_chargement
-- Optimisation (P2)
@06_optimisation.sql
@03c_releves_stockage.sql apres_optimisation
-- Récupération puis sécurité (P1) : ces scripts contiennent des erreurs volontaires
WHENEVER SQLERROR CONTINUE
@04a_preparation.sql
@04_recuperation.sql 2025-03-01 2025-04-01
@05_securite.sql
SELECT TO_CHAR(SYSTIMESTAMP,'YYYY-MM-DD HH24:MI:SS') AS fin_master FROM dual;
