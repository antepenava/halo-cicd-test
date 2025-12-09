-- liquibase formatted sql
-- changeset HALO:1764324641448 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_audit_clob_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_audit_clob_seq.sql:null:8d2c50c43ecca694e30aaebe15f969feeb414845:create

grant alter on halo.gom_audit_clob_seq to halodb;

grant select on halo.gom_audit_clob_seq to halodb;

-- grant select on halo.gom_audit_clob_seq to insiferoot;

