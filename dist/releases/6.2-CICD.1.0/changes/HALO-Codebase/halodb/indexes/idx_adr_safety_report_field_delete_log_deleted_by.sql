-- liquibase formatted sql
-- changeset HALODB:1764329102194 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_field_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_field_delete_log_deleted_by.sql:null:6ce9952f0a7dd19d06fcf9432b73bdd70b1bb5cd:create

create index halodb.idx_adr_safety_report_field_delete_log_deleted_by on
    halodb.adr_safety_report_field_delete_log (
        deleted_by
    );

