-- liquibase formatted sql
-- changeset HALO:1764324645121 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_rmd_x_risk_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_rmd_x_risk_seq.sql:null:afa99744ce7d9bfc657f1de6c552e0463b7e49a2:create

grant alter on halo.gom_rmd_x_risk_seq to halodb;

grant select on halo.gom_rmd_x_risk_seq to halodb;

-- grant select on halo.gom_rmd_x_risk_seq to insiferoot;

