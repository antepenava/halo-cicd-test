-- liquibase formatted sql
-- changeset HALODB:1764329102813 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_rfi_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_rfi_entity_id.sql:null:d2450c5f9402fbe5f83155d1989e04545cb71724:create

create index halodb.idx_adr_safety_report_rfi_entity_id on
    halodb.adr_safety_report_rfi (
        entity_id
    );

