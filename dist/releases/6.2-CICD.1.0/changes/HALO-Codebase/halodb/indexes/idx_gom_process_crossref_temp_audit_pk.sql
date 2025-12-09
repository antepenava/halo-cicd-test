-- liquibase formatted sql
-- changeset HALODB:1764329136254 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_crossref_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_crossref_temp_audit_pk.sql:null:b288cdbda191175737dc628c7e52dcf784b103ec:create

create unique index halodb.idx_gom_process_crossref_temp_audit_pk on
    halodb.gom_process_crossref_temp_audit (
        audit_seq,
        old_new
    );

