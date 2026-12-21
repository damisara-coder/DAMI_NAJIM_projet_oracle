-- ATTENTION : supprime BOUTIQUE et les comptes de test. Ne pas lancer avant le rendu sans raison.
WHENEVER SQLERROR CONTINUE
DROP USER test_operateur CASCADE;
DROP USER test_reporting CASCADE;
DROP ROLE role_operateur;
DROP ROLE role_reporting;
DROP USER boutique CASCADE;
DROP TABLESPACE boutique_data INCLUDING CONTENTS AND DATAFILES;
