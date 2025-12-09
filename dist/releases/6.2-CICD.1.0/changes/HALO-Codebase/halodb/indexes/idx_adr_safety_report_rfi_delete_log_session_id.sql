-- liquibase formatted sql
-- changeset HALODB:1764329102758 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_rfi_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_rfi_delete_log_session_id.sql:null:9d572a3906cd58f0f429fc3dc485007cac21206c:create

create index halodb.idx_adr_safety_report_rfi_delete_log_session_id on
    halodb.adr_safety_report_rfi_delete_log (
        session_id
    );

