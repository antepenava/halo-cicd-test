-- liquibase formatted sql
-- changeset HALODB:1764329109428 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_audit_clob_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_audit_clob_pk.sql:null:5a38a809f4c0510bb2989405d071321c5a7bbefb:create

create unique index halodb.idx_gom_audit_clob_pk on
    halodb.gom_audit_clob (
        gom_audit_clob_id
    );

