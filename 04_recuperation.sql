-- Récupération complète, scriptée. Usage : @04_recuperation.sql 2025-03-01 2025-04-01
-- Préalable : 04a_preparation.sql exécuté ; dossier /opt/oracle/backup/dpump existant
WHENEVER SQLERROR CONTINUE
SET VERIFY OFF
DEFINE v_d1 = &1
DEFINE v_d2 = &2
@04b_controles.sql t0_reference
COLUMN t0 NEW_VALUE v_t0
SELECT TO_CHAR(SYSTIMESTAMP,'YYYY-MM-DD HH24:MI:SS') AS t0 FROM dual;
HOST expdp tp_backup/TpBackup2026@//localhost:1521/freepdb1 schemas=BOUTIQUE directory=DP_DIR dumpfile=boutique_t0.dmp logfile=exp_t0.log reuse_dumpfiles=y flashback_time=systimestamp
HOST cp /opt/oracle/backup/dpump/exp_t0.log resultats/exp_t0.log
@04c_activite.sql
@04b_controles.sql avant_incident
@04d_incident.sql &v_d1 &v_d2
@04b_controles.sql apres_incident
COLUMN t_debut NEW_VALUE v_debut
SELECT TO_CHAR(SYSTIMESTAMP,'YYYY-MM-DD HH24:MI:SS') AS t_debut FROM dual;
DROP USER boutique CASCADE;
HOST impdp tp_backup/TpBackup2026@//localhost:1521/freepdb1 schemas=BOUTIQUE directory=DP_DIR dumpfile=boutique_t0.dmp logfile=imp_t0.log
HOST cp /opt/oracle/backup/dpump/imp_t0.log resultats/imp_t0.log
EXEC DBMS_STATS.GATHER_SCHEMA_STATS('BOUTIQUE');
@04b_controles.sql apres_restauration
COLUMN t_fin NEW_VALUE v_fin
SELECT TO_CHAR(SYSTIMESTAMP,'YYYY-MM-DD HH24:MI:SS') AS t_fin FROM dual;
SPOOL resultats/rto_rpo.log
SELECT (TO_TIMESTAMP('&v_fin','YYYY-MM-DD HH24:MI:SS') - TO_TIMESTAMP('&v_debut','YYYY-MM-DD HH24:MI:SS')) AS rto FROM dual;
SELECT (TO_TIMESTAMP('&t1_val','YYYY-MM-DD HH24:MI:SS') - TO_TIMESTAMP('&v_t0','YYYY-MM-DD HH24:MI:SS')) AS fenetre_rpo_t0_a_t1 FROM dual;
SPOOL OFF
