-- liquibase formatted sql
-- changeset HALODB:1764329884521 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_adr_safety_report_field.sql
-- sqlcl_snapshot src/database/halodb/views/vw_adr_safety_report_field.sql:null:12c70806e010913e7ee7d5e2d09b2bc976db2c12:create

create or replace force editionable view halodb.vw_adr_safety_report_field (
    adr_safety_report_field_id,
    adr_safety_report_id,
    master_id,
    revision,
    field_name,
    field_value,
    last_modified_date
) as
    select
        src.adr_safety_report_field_id,
        src.adr_safety_report_id,
        src.master_id,
        src.revision,
        src.field_name,
        src.field_value,
        src.last_modified_date
    from
        halodb.adr_safety_report_field src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

