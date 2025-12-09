-- liquibase formatted sql
-- changeset HALODB:1764329131701 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_metadata_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_metadata_temp_audit_pk.sql:null:04ac5c65d18d5de9eeff5de727a7d102bbc942c9:create

create unique index halodb.idx_gom_lv_metadata_temp_audit_pk on
    halodb.gom_lv_metadata_temp_audit (
        audit_seq,
        old_new
    );

