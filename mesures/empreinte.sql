SET ECHO OFF TIMING OFF LINESIZE 150 NUMWIDTH 25
SPOOL resultats/empreinte_&1..log
SELECT COUNT(*) nb, SUM(ORA_HASH(id_commande || '|' || id_client || '|' ||
  TO_CHAR(date_commande,'YYYYMMDDHH24MISS') || '|' || statut)) empreinte
FROM boutique.commandes;
SELECT COUNT(*) nb, SUM(quantite) qte, SUM(quantite * prix_unitaire) total
FROM boutique.lignes_commande;
SPOOL OFF
