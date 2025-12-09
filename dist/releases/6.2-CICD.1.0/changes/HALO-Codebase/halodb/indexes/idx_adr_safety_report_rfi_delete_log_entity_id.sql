-- liquibase formatted sql
-- changeset HALODB:1764329102708 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_rfi_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_rfi_delete_log_entity_id.sql:null:6be343c6f57f487ca738c20c0cac00299b738f9e:create

create index halodb.idx_adr_safety_report_rfi_delete_log_entity_id on
    halodb.adr_safety_report_rfi_delete_log (
        entity_id
    );

