-- Partie 4 complète, dans l'ordre (SYSDBA dans FREEPDB1). Durée : environ 5 minutes
WHENEVER SQLERROR CONTINUE
@05a_comptes_profil.sql
@05b_audit_politiques.sql
@05c_verrouillage.sql
@05d_incident_audite.sql
HOST sleep 60
@05e_trace_reparation.sql
@05f_cout_audit.sql
@05g_donnees_perso.sql
@05h_injection.sql
