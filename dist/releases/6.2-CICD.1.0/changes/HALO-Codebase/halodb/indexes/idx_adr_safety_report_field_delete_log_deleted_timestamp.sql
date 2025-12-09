-- liquibase formatted sql
-- changeset HALODB:1764329102300 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_field_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_field_delete_log_deleted_timestamp.sql:null:1581f2e577c4129116082c69b193b4dcb2a1760c:create

create index halodb.idx_adr_safety_report_field_delete_log_deleted_timestamp on
    halodb.adr_safety_report_field_delete_log (
        deleted_timestamp
    );

