-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329957990 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_custom_report_analysis.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_custom_report_analysis.sql:null:2408062aa813e145974945fe10675b546d2e9186:create

create or replace force editionable view interface_datamart.vw_gom_custom_report_analysis (
    id,
    flow_id,
    frequency_id,
    page_id,
    master_id,
    revision,
    application_user,
    created_by,
    created_date,
    description,
    is_default,
    last_modified_by,
    name,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.flow_id,
        src.frequency_id,
        src.page_id,
        src.master_id,
        src.revision,
        src.application_user,
        src.created_by,
        src.created_date,
        src.description,
        src.is_default,
        src.last_modified_by,
        src.name,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_custom_report_analysis src;

