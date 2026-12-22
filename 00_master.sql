-- À lancer en SYSDBA, après ALTER SESSION SET CONTAINER = FREEPDB1
-- Le reset (00_reset.sql) n'est PAS appelé ici : à lancer à la main, seulement pour reconstruire.
WHENEVER SQLERROR EXIT FAILURE
@00_env.sql
ALTER SESSION SET CONTAINER = &pdb;
@01_schema.sql
@02_chargement.sql
@03_acces.sql
@06_optimisation.sql
@03b_tests_acces.sql
