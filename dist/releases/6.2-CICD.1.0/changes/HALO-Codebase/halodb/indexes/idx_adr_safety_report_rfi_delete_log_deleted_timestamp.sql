-- liquibase formatted sql
-- changeset HALODB:1764329102660 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_rfi_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_rfi_delete_log_deleted_timestamp.sql:null:d8982c33dbb9bf998c770ef57d7ddfef507f810f:create

create index halodb.idx_adr_safety_report_rfi_delete_log_deleted_timestamp on
    halodb.adr_safety_report_rfi_delete_log (
        deleted_timestamp
    );

