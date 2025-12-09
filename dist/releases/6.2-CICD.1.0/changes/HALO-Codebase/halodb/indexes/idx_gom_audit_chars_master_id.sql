-- liquibase formatted sql
-- changeset HALODB:1764329109239 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_audit_chars_master_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_audit_chars_master_id.sql:null:38a64b7a60b101a762c7ce05b177bbc1efab1bff:create

create index halodb.idx_gom_audit_chars_master_id on
    halodb.gom_audit_chars (
        process_record_id
    );

