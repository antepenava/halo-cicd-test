-- liquibase formatted sql
-- changeset HALODB:1764329889669 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_custom_reports_worksheet_conditions.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_custom_reports_worksheet_conditions.sql:null:d899a6fa1cdd9dc5fe63dd861f086a0b87ae60be:create

create or replace force editionable view halodb.vw_gom_custom_reports_worksheet_conditions (
    id,
    flow_id,
    page_id,
    worksheet_id,
    report_id,
    name,
    condition_type,
    allow_delete,
    column_name,
    operator,
    expr_type,
    expr,
    expr2,
    time_zone,
    condition_sql,
    condition_display,
    enabled,
    highlight_sequence,
    row_bg_color,
    row_font_color,
    row_format,
    column_bg_color,
    column_font_color,
    column_format,
    created_on,
    created_by,
    updated_on,
    updated_by,
    security_group_id,
    analysis_id,
    entity_id
) as
    select
        id,
        flow_id,
        page_id,
        worksheet_id,
        report_id,
        name,
        condition_type,
        allow_delete,
        column_name,
        operator,
        expr_type,
        expr,
        expr2,
        time_zone,
        condition_sql,
        condition_display,
        enabled,
        highlight_sequence,
        row_bg_color,
        row_font_color,
        row_format,
        column_bg_color,
        column_font_color,
        column_format,
        created_on,
        created_by,
        updated_on,
        updated_by,
        security_group_id,
        analysis_id,
        entity_id
    from
        halodb.gom_custom_reports_worksheet_conditions src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

