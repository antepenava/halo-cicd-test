-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329958494 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_custom_reports_worksheet_pivot.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_custom_reports_worksheet_pivot.sql:null:5d062efd8e3025df2ca7fbd257925a38c1042baf:create

create or replace force editionable view interface_datamart.vw_gom_custom_reports_worksheet_pivot (
    id,
    analysis_id,
    flow_id,
    page_id,
    report_id,
    security_group_id,
    worksheet_id,
    created_by,
    created_on,
    pivot_columns,
    row_columns,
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
        src.created_by,
        src.created_on,
        src.pivot_columns,
        src.row_columns,
        src.updated_by,
        src.updated_on,
        src.rowid as source_rowid
    from
        halodb.vw_gom_custom_reports_worksheet_pivot src;

