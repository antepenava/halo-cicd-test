-- liquibase formatted sql
-- changeset HALO:1764324643574 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_fu_intake_staging_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_fu_intake_staging_seq.sql:null:d4eb30d82b709df672c3e369283dbb759e7328f5:create

grant alter on halo.gom_fu_intake_staging_seq to halodb;

grant select on halo.gom_fu_intake_staging_seq to halodb;

-- grant select on halo.gom_fu_intake_staging_seq to insiferoot;

