-- liquibase formatted sql
-- changeset HALODB:1764329109177 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_audit_chars_id2.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_audit_chars_id2.sql:null:eacebb60c6fc948b99e0a9da37415c8634f654ab:create

create index halodb.idx_gom_audit_chars_id2 on
    halodb.gom_audit_chars (
        process_record_id,
        record_version
    );

