-- liquibase formatted sql
-- changeset HALODB:1764329109303 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_audit_chars_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_audit_chars_pk.sql:null:3fbfa781b8584eb0aad9c3284c15ab0439347f84:create

create unique index halodb.idx_gom_audit_chars_pk on
    halodb.gom_audit_chars (
        gom_audit_chars_id
    );

