-- liquibase formatted sql
-- changeset HALODB:1764329102566 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_rfi_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_rfi_delete_log_deleted_by.sql:null:5f293d85ce3b7d84111ed1b4a3bdeeb3de2324d5:create

create index halodb.idx_adr_safety_report_rfi_delete_log_deleted_by on
    halodb.adr_safety_report_rfi_delete_log (
        deleted_by
    );

