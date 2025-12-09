-- liquibase formatted sql
-- changeset HALODB:1764329884660 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_adr_safety_report_rfi.sql
-- sqlcl_snapshot src/database/halodb/views/vw_adr_safety_report_rfi.sql:null:bc28e1bfd235f40ee9564a17e5d333fa079cab9f:create

create or replace force editionable view halodb.vw_adr_safety_report_rfi (
    adr_safety_report_rfi_id,
    adr_safety_report_id,
    master_id,
    revision,
    template_id,
    rfi_letter_narrative,
    rfi_type_id,
    last_modified_date
) as
    select
        src.adr_safety_report_rfi_id,
        src.adr_safety_report_id,
        src.master_id,
        src.revision,
        src.template_id,
        src.rfi_letter_narrative,
        src.rfi_type_id,
        src.last_modified_date
    from
        halodb.adr_safety_report_rfi src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

