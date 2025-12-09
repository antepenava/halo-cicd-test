-- liquibase formatted sql
-- changeset HALODB:1764329889560 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_custom_reports_worksheet_computation.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_custom_reports_worksheet_computation.sql:null:59faad2c78e566280696501b416aef2914bee2eb:create

create or replace force editionable view halodb.vw_gom_custom_reports_worksheet_computation (
    id,
    flow_id,
    page_id,
    worksheet_id,
    report_id,
    db_column_name,
    column_identifier,
    computation_expr,
    format_mask,
    column_type,
    column_label,
    report_label,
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
        db_column_name,
        column_identifier,
        computation_expr,
        format_mask,
        column_type,
        column_label,
        report_label,
        created_on,
        created_by,
        updated_on,
        updated_by,
        security_group_id,
        analysis_id,
        src.entity_id
    from
        halodb.gom_custom_reports_worksheet_computation src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

