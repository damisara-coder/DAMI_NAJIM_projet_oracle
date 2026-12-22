ALTER SESSION SET CURRENT_SCHEMA = boutique;
SET LINESIZE 150 PAGESIZE 100
SPOOL resultats/cout_index.log
SELECT segment_name, ROUND(bytes/1024/1024, 1) mo FROM dba_segments
WHERE owner = 'BOUTIQUE' ORDER BY bytes DESC;

DROP INDEX idx_cmd_client_date;
DROP INDEX idx_cmd_date_statut;
PROMPT CONFIG A : sans index
@mesures/cout_serie.sql

CREATE INDEX idx_cmd_client_date ON commandes (id_client, date_commande, id_commande);
PROMPT CONFIG B : index client_date
@mesures/cout_serie.sql

CREATE INDEX idx_cmd_date_statut ON commandes (date_commande, statut, id_commande);
PROMPT CONFIG C : les deux index
@mesures/cout_serie.sql
SPOOL OFF
