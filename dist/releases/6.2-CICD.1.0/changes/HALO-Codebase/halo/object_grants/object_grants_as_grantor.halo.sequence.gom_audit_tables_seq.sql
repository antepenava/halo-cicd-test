-- liquibase formatted sql
-- changeset HALO:1764324641490 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_audit_tables_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_audit_tables_seq.sql:null:29581839ac1a9720f3d096939949c6c5b8715133:create

grant alter on halo.gom_audit_tables_seq to halodb;

grant select on halo.gom_audit_tables_seq to halodb;

-- grant select on halo.gom_audit_tables_seq to insiferoot;

