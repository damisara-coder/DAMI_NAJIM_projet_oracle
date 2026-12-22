EXEC :date_debut := '2025-01-01'; :date_fin := '2026-01-01';
@mesures/opt.sql &1._r2_12mois r2.sql
EXEC :date_debut := '2025-12-01';
@mesures/opt.sql &1._r2_1mois r2.sql
EXEC :date_debut := '2025-10-01';
@mesures/opt.sql &1._r3_3mois r3.sql
