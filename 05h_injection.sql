-- 4.4 Injection SQL : version vulnérable et version corrigée
WHENEVER SQLERROR CONTINUE
SET SERVEROUTPUT ON
SET ECHO ON
SPOOL resultats/injection.log
CREATE OR REPLACE PROCEDURE boutique.rechercher_clients_vuln (p_nom IN VARCHAR2) AUTHID DEFINER AS
  c SYS_REFCURSOR; v_id NUMBER; v_nom VARCHAR2(100); n PLS_INTEGER := 0;
BEGIN
  OPEN c FOR 'SELECT id_client, nom FROM boutique.clients WHERE nom = ''' || p_nom || '''';
  LOOP FETCH c INTO v_id, v_nom; EXIT WHEN c%NOTFOUND; n := n + 1; END LOOP;
  CLOSE c;
  DBMS_OUTPUT.PUT_LINE(n || ' client(s) trouve(s)');
END;
/
CREATE OR REPLACE PROCEDURE boutique.rechercher_clients (p_nom IN VARCHAR2) AUTHID DEFINER AS
  c SYS_REFCURSOR; v_id NUMBER; v_nom VARCHAR2(100); n PLS_INTEGER := 0;
BEGIN
  OPEN c FOR 'SELECT id_client, nom FROM boutique.clients WHERE nom = :nom' USING p_nom;
  LOOP FETCH c INTO v_id, v_nom; EXIT WHEN c%NOTFOUND; n := n + 1; END LOOP;
  CLOSE c;
  DBMS_OUTPUT.PUT_LINE(n || ' client(s) trouve(s)');
END;
/
GRANT EXECUTE ON boutique.rechercher_clients TO role_operateur;
PROMPT --- Nom normal
BEGIN boutique.rechercher_clients_vuln('Client 1'); END;
/
BEGIN boutique.rechercher_clients('Client 1'); END;
/
PROMPT --- Valeur d'injection
BEGIN boutique.rechercher_clients_vuln(q'[' OR 1=1 --]'); END;
/
BEGIN boutique.rechercher_clients(q'[' OR 1=1 --]'); END;
/
PROMPT --- L'operateur : version corrigee autorisee, version vulnerable refusee
CONNECT test_operateur/"Oper#Projet2026"@//localhost:1521/freepdb1
SET SERVEROUTPUT ON
BEGIN boutique.rechercher_clients('Client 1'); END;
/
BEGIN boutique.rechercher_clients_vuln('Client 1'); END;
/
CONNECT / AS SYSDBA
ALTER SESSION SET CONTAINER = FREEPDB1;
SHOW CON_NAME
SPOOL OFF
