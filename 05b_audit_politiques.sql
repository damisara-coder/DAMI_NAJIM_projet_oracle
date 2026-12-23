-- 4.2 Politiques d'audit unifié (SYSDBA dans FREEPDB1)
WHENEVER SQLERROR CONTINUE
SET LINESIZE 150
COLUMN policy_name FORMAT A30
SPOOL resultats/audit_politiques.log
CREATE AUDIT POLICY pol_suppressions ACTIONS DELETE ON boutique.commandes, DELETE ON boutique.lignes_commande;
CREATE AUDIT POLICY pol_prix ACTIONS UPDATE ON boutique.produits;
CREATE AUDIT POLICY pol_echecs_connexion ACTIONS LOGON;
AUDIT POLICY pol_suppressions;
AUDIT POLICY pol_prix;
AUDIT POLICY pol_echecs_connexion WHENEVER NOT SUCCESSFUL;
SELECT DISTINCT policy_name FROM audit_unified_enabled_policies WHERE policy_name LIKE 'POL%' ORDER BY policy_name;
SPOOL OFF
