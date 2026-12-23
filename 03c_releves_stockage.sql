-- Relevé de stockage. Usage : @03c_releves_stockage.sql etiquette (ex. apres_chargement, apres_optimisation)
-- DBA_SEGMENTS filtré sur BOUTIQUE remplace USER_SEGMENTS (le propriétaire ne se connecte pas)
SET VERIFY OFF
SET PAGESIZE 100
SET LINESIZE 150
COLUMN segment_name FORMAT A30
COLUMN segment_type FORMAT A15
COLUMN tablespace_name FORMAT A20
COLUMN username FORMAT A15
SPOOL resultats/stockage_&1..log
PROMPT === Stockage : &1 ===
SELECT segment_name, segment_type, ROUND(bytes/1024/1024,2) AS mo FROM dba_segments WHERE owner = 'BOUTIQUE' ORDER BY bytes DESC;
SELECT ROUND(SUM(bytes)/1024/1024,2) AS total_mo FROM dba_segments WHERE owner = 'BOUTIQUE';
SELECT tablespace_name, ROUND(SUM(bytes)/1024/1024,1) AS taille_fichiers_mo FROM dba_data_files WHERE tablespace_name = 'BOUTIQUE_DATA' GROUP BY tablespace_name;
SELECT username, tablespace_name, ROUND(bytes/1024/1024,2) AS utilise_mo, max_bytes FROM dba_ts_quotas WHERE username = 'BOUTIQUE';
SPOOL OFF
