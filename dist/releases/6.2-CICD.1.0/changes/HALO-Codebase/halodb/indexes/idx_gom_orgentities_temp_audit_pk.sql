-- liquibase formatted sql
-- changeset HALODB:1764329134536 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentities_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentities_temp_audit_pk.sql:null:6431440340a578895b518fbe37d110215ab35f66:create

create unique index halodb.idx_gom_orgentities_temp_audit_pk on
    halodb.gom_orgentities_temp_audit (
        audit_seq,
        old_new
    );

