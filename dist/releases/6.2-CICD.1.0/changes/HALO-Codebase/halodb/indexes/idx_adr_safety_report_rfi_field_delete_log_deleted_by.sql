-- liquibase formatted sql
-- changeset HALODB:1764329102868 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_rfi_field_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_rfi_field_delete_log_deleted_by.sql:null:8b8b8284013befdf27735f5415696b46009e5c10:create

create index halodb.idx_adr_safety_report_rfi_field_delete_log_deleted_by on
    halodb.adr_safety_report_rfi_field_delete_log (
        deleted_by
    );

