ALTER SESSION SET CURRENT_SCHEMA = boutique;
SET LINESIZE 200 PAGESIZE 100 SERVEROUTPUT OFF VERIFY OFF
VARIABLE date_debut VARCHAR2(10)
VARIABLE date_fin VARCHAR2(10)
VARIABLE id_client NUMBER
EXEC :date_debut := '2025-01-01'; :date_fin := '2026-01-01'; :id_client := 1;
@mesures/cas.sql r1_gros r1.sql
EXEC :id_client := 5000;
@mesures/cas.sql r1_typique r1.sql
@mesures/cas.sql r2_12mois r2.sql
EXEC :date_debut := '2025-12-01';
@mesures/cas.sql r2_1mois r2.sql
EXEC :date_debut := '2025-10-01';
@mesures/cas.sql r3_3mois r3.sql
