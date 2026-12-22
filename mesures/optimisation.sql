ALTER SESSION SET CURRENT_SCHEMA = boutique;
SET LINESIZE 200 PAGESIZE 100 SERVEROUTPUT OFF VERIFY OFF
VARIABLE date_debut VARCHAR2(10)
VARIABLE date_fin VARCHAR2(10)
VARIABLE id_client NUMBER

-- V1 : requete d'origine + index composite
CREATE INDEX idx_cmd_client_date ON commandes (id_client, date_commande, id_commande);
EXEC :date_debut := '2025-01-01'; :date_fin := '2026-01-01'; :id_client := 1;
@mesures/opt.sql v1_r1_gros r1.sql
-- V2 : reecriture + meme index
@mesures/opt.sql v2_r1_gros r1_v2.sql
EXEC :id_client := 5000;
@mesures/opt.sql v1_r1_typique r1.sql
@mesures/opt.sql v2_r1_typique r1_v2.sql
DROP INDEX idx_cmd_client_date;

-- Essai 1 pour R2 et R3
CREATE INDEX idx_cmd_date_statut ON commandes (date_commande, statut, id_commande);
@mesures/essais_r2r3.sql e1
DROP INDEX idx_cmd_date_statut;

-- Essai 2 : index couvrant sur les lignes
CREATE INDEX idx_lig_couvrant ON lignes_commande (id_commande, id_produit, quantite);
@mesures/essais_r2r3.sql e2
DROP INDEX idx_lig_couvrant;

-- Index retenu pour R1
CREATE INDEX idx_cmd_client_date ON commandes (id_client, date_commande, id_commande);
