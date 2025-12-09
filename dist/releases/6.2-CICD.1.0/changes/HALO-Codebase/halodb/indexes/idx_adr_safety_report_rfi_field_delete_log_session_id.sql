-- liquibase formatted sql
-- changeset HALODB:1764329103123 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_rfi_field_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_rfi_field_delete_log_session_id.sql:null:c463f5da08510145b6897849b519d0d76f06ec67:create

create index halodb.idx_adr_safety_report_rfi_field_delete_log_session_id on
    halodb.adr_safety_report_rfi_field_delete_log (
        session_id
    );

