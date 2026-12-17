-- À lancer en SYSTEM sur FREEPDB1
@00_reset.sql
WHENEVER SQLERROR EXIT FAILURE
@01_schema.sql
@jeu_test.sql
@03_acces.sql
@03b_tests_acces.sql
