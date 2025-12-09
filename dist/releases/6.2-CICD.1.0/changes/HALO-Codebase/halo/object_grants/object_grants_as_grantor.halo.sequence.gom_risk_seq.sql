-- liquibase formatted sql
-- changeset HALO:1764324645016 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_risk_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_risk_seq.sql:null:d40ef33e8bb6e97f5423ca471deeceee919822dd:create

grant alter on halo.gom_risk_seq to halodb;

grant select on halo.gom_risk_seq to halodb;

-- grant select on halo.gom_risk_seq to insiferoot;

