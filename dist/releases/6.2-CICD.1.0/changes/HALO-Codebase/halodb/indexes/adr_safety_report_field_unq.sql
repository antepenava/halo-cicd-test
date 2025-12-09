-- liquibase formatted sql
-- changeset HALODB:1764329091329 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\adr_safety_report_field_unq.sql
-- sqlcl_snapshot src/database/halodb/indexes/adr_safety_report_field_unq.sql:null:1f20edffa4630f78264ffe40c903c27c5c183556:create

create unique index halodb.adr_safety_report_field_unq on
    halodb.adr_safety_report_field (
        adr_safety_report_id,
        field_name,
        entity_id
    );

