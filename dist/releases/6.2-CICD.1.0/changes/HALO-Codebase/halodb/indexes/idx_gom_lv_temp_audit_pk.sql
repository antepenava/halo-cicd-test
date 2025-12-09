-- liquibase formatted sql
-- changeset HALODB:1764329131888 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_temp_audit_pk.sql:null:38dfdfbe16dc11bbb41844ff776d68c0488bc321:create

create unique index halodb.idx_gom_lv_temp_audit_pk on
    halodb.gom_lv_temp_audit (
        audit_seq,
        old_new
    );

