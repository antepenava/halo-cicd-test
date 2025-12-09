-- liquibase formatted sql
-- changeset HALODB:1764329103183 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_rfi_field_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_rfi_field_entity_id.sql:null:362eddc0040b234cbae2ec58ccd77381e5f357fa:create

create index halodb.idx_adr_safety_report_rfi_field_entity_id on
    halodb.adr_safety_report_rfi_field (
        entity_id
    );

