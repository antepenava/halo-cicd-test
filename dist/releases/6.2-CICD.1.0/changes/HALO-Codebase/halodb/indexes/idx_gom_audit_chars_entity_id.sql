-- liquibase formatted sql
-- changeset HALODB:1764329109109 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_audit_chars_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_audit_chars_entity_id.sql:null:c40957d8589079587dad491d7aedcdeee6eaf51d:create

create index halodb.idx_gom_audit_chars_entity_id on
    halodb.gom_audit_chars (
        entity_id
    );

