-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329958071 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_custom_reports_worksheet_computation.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_custom_reports_worksheet_computation.sql:null:d450de0521328b68ca11b8c9f92d5d4e70104fe5:create

create or replace force editionable view interface_datamart.vw_gom_custom_reports_worksheet_computation (
    id,
    analysis_id,
    flow_id,
    page_id,
    report_id,
    security_group_id,
    worksheet_id,
    column_identifier,
    column_label,
    column_type,
    computation_expr,
    created_by,
    created_on,
    db_column_name,
    format_mask,
    report_label,
    updated_by,
    updated_on,
    source_rowid
) as
    select
        src.id,
        src.analysis_id,
        src.flow_id,
        src.page_id,
        src.report_id,
        src.security_group_id,
        src.worksheet_id,
        src.column_identifier,
        src.column_label,
        src.column_type,
        src.computation_expr,
        src.created_by,
        src.created_on,
        src.db_column_name,
        src.format_mask,
        src.report_label,
        src.updated_by,
        src.updated_on,
        src.rowid as source_rowid
    from
        halodb.vw_gom_custom_reports_worksheet_computation src;

