@00_env.sql
-- Préparation de la récupération (SYSDBA dans la PDB). Le dossier &dpdir est créé par le master.
WHENEVER SQLERROR CONTINUE
CREATE OR REPLACE DIRECTORY dp_dir AS '&dpdir';
CREATE USER tp_backup IDENTIFIED BY "TpBackup2026";
ALTER USER tp_backup IDENTIFIED BY "TpBackup2026" ACCOUNT UNLOCK;
ALTER USER tp_backup QUOTA 100M ON users;
GRANT CREATE SESSION, DATAPUMP_EXP_FULL_DATABASE, DATAPUMP_IMP_FULL_DATABASE TO tp_backup;
GRANT READ, WRITE ON DIRECTORY dp_dir TO tp_backup;
SELECT directory_name, directory_path FROM dba_directories WHERE directory_name = 'DP_DIR';
SELECT username, account_status FROM dba_users WHERE username = 'TP_BACKUP';
