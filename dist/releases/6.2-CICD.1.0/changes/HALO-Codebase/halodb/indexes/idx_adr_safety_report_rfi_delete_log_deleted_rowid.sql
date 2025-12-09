-- liquibase formatted sql
-- changeset HALODB:1764329102611 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_rfi_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_rfi_delete_log_deleted_rowid.sql:null:022d01b71f363a074359bcbed5f968b3e9daa676:create

create index halodb.idx_adr_safety_report_rfi_delete_log_deleted_rowid on
    halodb.adr_safety_report_rfi_delete_log (
        deleted_rowid
    );

