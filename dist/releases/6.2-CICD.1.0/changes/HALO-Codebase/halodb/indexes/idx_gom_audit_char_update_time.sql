-- liquibase formatted sql
-- changeset HALODB:1764329109046 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_audit_char_update_time.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_audit_char_update_time.sql:null:64ff012ee19b0996167fafe12c421903f58a3a26:create

create index halodb.idx_gom_audit_char_update_time on
    halodb.gom_audit_chars (
        update_time
    );

