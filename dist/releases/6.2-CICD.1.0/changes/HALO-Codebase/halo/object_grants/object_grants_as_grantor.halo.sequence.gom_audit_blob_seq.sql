-- liquibase formatted sql
-- changeset HALO:1764324641406 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_audit_blob_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_audit_blob_seq.sql:null:f0d63894cea5072531f459c63e2c838732186eed:create

grant alter on halo.gom_audit_blob_seq to halodb;

grant select on halo.gom_audit_blob_seq to halodb;

-- grant select on halo.gom_audit_blob_seq to insiferoot;

