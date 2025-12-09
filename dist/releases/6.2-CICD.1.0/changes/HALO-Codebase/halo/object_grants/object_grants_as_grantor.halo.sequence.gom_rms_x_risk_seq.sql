-- liquibase formatted sql
-- changeset HALO:1764324645314 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_rms_x_risk_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_rms_x_risk_seq.sql:null:04283767067fa0fcb3993dee09c135eae11036a8:create

grant alter on halo.gom_rms_x_risk_seq to halodb;

grant select on halo.gom_rms_x_risk_seq to halodb;

-- grant select on halo.gom_rms_x_risk_seq to insiferoot;

