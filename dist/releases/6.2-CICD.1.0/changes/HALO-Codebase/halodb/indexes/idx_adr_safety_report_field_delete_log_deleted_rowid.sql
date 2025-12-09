-- liquibase formatted sql
-- changeset HALODB:1764329102246 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_field_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_field_delete_log_deleted_rowid.sql:null:511b898eb69a7b52e97ae9230c7548c3cbf7e21e:create

create index halodb.idx_adr_safety_report_field_delete_log_deleted_rowid on
    halodb.adr_safety_report_field_delete_log (
        deleted_rowid
    );

