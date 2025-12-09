-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329954048 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_safety_report_rfi.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_safety_report_rfi.sql:null:25d56426cbc4ef364cd9d2cbe79b589384009a2a:create

create or replace force editionable view interface_datamart.vw_adr_safety_report_rfi (
    adr_safety_report_rfi_id,
    adr_safety_report_id,
    master_id,
    revision,
    template_id,
    rfi_letter_narrative,
    rfi_type_id,
    last_modified_date,
    source_rowid
) as
    select
        src.adr_safety_report_rfi_id,
        src.adr_safety_report_id,
        src.master_id,
        src.revision,
        src.template_id,
        src.rfi_letter_narrative,
        src.rfi_type_id,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_adr_safety_report_rfi src;

