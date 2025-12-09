-- liquibase formatted sql
-- changeset HALO:1764324648851 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_audit_chars_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_audit_chars_pk.sql:null:49db88a7d416ee0e7d22bd33c28ccf8ff1130f2e:create

grant alter on halo.seq_gom_audit_chars_pk to halodb;

grant select on halo.seq_gom_audit_chars_pk to halodb;

-- grant select on halo.seq_gom_audit_chars_pk to insiferoot;

