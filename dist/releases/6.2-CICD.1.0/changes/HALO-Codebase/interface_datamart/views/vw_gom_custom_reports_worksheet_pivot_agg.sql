-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329958570 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_custom_reports_worksheet_pivot_agg.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_custom_reports_worksheet_pivot_agg.sql:null:0170e3c5ed2a0314b06fe86f72f66d710966c757:create

create or replace force editionable view interface_datamart.vw_gom_custom_reports_worksheet_pivot_agg (
    id,
    analysis_id,
    pivot_id,
    security_group_id,
    column_label,
    column_name,
    created_by,
    created_on,
    db_column_name,
    display_seq,
    display_sum,
    format_mask,
    function_name,
    updated_by,
    updated_on,
    source_rowid
) as
    select
        src.id,
        src.analysis_id,
        src.pivot_id,
        src.security_group_id,
        src.column_label,
        src.column_name,
        src.created_by,
        src.created_on,
        src.db_column_name,
        src.display_seq,
        src.display_sum,
        src.format_mask,
        src.function_name,
        src.updated_by,
        src.updated_on,
        src.rowid as source_rowid
    from
        halodb.vw_gom_custom_reports_worksheet_pivot_agg src;

