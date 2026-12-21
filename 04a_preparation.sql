-- Préparation de la récupération (à lancer en SYSDBA dans FREEPDB1)
-- Le dossier /opt/oracle/backup/dpump doit exister (mkdir en shell oracle)
WHENEVER SQLERROR CONTINUE
CREATE OR REPLACE DIRECTORY dp_dir AS '/opt/oracle/backup/dpump';
CREATE USER tp_backup IDENTIFIED BY "TpBackup2026";
GRANT CREATE SESSION, DATAPUMP_EXP_FULL_DATABASE, DATAPUMP_IMP_FULL_DATABASE TO tp_backup;
GRANT READ, WRITE ON DIRECTORY dp_dir TO tp_backup;
SELECT directory_name, directory_path FROM dba_directories WHERE directory_name = 'DP_DIR';
SELECT username, account_status FROM dba_users WHERE username = 'TP_BACKUP';
ALTER USER tp_backup QUOTA 100M ON users;
ALTER USER tp_backup QUOTA 100M ON users;
