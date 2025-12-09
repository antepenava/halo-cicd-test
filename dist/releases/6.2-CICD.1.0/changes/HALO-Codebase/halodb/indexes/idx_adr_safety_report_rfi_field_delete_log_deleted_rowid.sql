-- liquibase formatted sql
-- changeset HALODB:1764329102924 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_rfi_field_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_rfi_field_delete_log_deleted_rowid.sql:null:4be694bc7f0ecbf6bc479684c563b0881d9f0057:create

create index halodb.idx_adr_safety_report_rfi_field_delete_log_deleted_rowid on
    halodb.adr_safety_report_rfi_field_delete_log (
        deleted_rowid
    );

