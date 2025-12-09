-- liquibase formatted sql
-- changeset HALODB:1764329102988 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_rfi_field_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_rfi_field_delete_log_deleted_timestamp.sql:null:986ff3133bc994c274951c1c02c80efbf3829301:create

create index halodb.idx_adr_safety_report_rfi_field_delete_log_deleted_timestamp on
    halodb.adr_safety_report_rfi_field_delete_log (
        deleted_timestamp
    );

