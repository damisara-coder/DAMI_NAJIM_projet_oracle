-- 4.1 Démonstration du verrouillage : 5 échecs, puis ORA-28000 (compte TEST_REPORTING)
WHENEVER SQLERROR CONTINUE
SET ECHO ON
SET LINESIZE 150
COLUMN username FORMAT A20
COLUMN account_status FORMAT A20
SPOOL resultats/verrouillage.log
CONNECT test_reporting/"Faux#Mdp1"@//localhost:1521/freepdb1
CONNECT test_reporting/"Faux#Mdp2"@//localhost:1521/freepdb1
CONNECT test_reporting/"Faux#Mdp3"@//localhost:1521/freepdb1
CONNECT test_reporting/"Faux#Mdp4"@//localhost:1521/freepdb1
CONNECT test_reporting/"Faux#Mdp5"@//localhost:1521/freepdb1
-- 6e tentative, avec le BON mot de passe : le compte est verrouillé
CONNECT test_reporting/"Repo#Projet2026"@//localhost:1521/freepdb1
CONNECT / AS SYSDBA
ALTER SESSION SET CONTAINER = FREEPDB1;
SELECT username, account_status, TO_CHAR(lock_date,'YYYY-MM-DD HH24:MI:SS') AS verrouille_le FROM dba_users WHERE username = 'TEST_REPORTING';
ALTER USER test_reporting ACCOUNT UNLOCK;
SELECT username, account_status FROM dba_users WHERE username = 'TEST_REPORTING';
CONNECT test_reporting/"Repo#Projet2026"@//localhost:1521/freepdb1
SELECT COUNT(1) FROM boutique.v_ventes;
CONNECT / AS SYSDBA
ALTER SESSION SET CONTAINER = FREEPDB1;
SHOW CON_NAME
SPOOL OFF
