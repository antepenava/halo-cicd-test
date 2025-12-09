-- liquibase formatted sql
-- changeset HALO:1764324645067 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_risk_x_rmm_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_risk_x_rmm_seq.sql:null:d2fe3f38675c42d86ad787af4c8c8e2c1155089a:create

grant alter on halo.gom_risk_x_rmm_seq to halodb;

grant select on halo.gom_risk_x_rmm_seq to halodb;

-- grant select on halo.gom_risk_x_rmm_seq to insiferoot;

