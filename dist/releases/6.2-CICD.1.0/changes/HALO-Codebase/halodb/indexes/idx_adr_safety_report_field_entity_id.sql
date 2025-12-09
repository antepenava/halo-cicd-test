-- liquibase formatted sql
-- changeset HALODB:1764329102459 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_field_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_field_entity_id.sql:null:526e4131ecc11069e23b40809e8d574499eae0de:create

create index halodb.idx_adr_safety_report_field_entity_id on
    halodb.adr_safety_report_field (
        entity_id
    );

