-- liquibase formatted sql
-- changeset HALODB:1764329890131 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_custom_reports_worksheet_pivot_agg.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_custom_reports_worksheet_pivot_agg.sql:null:e4d4fd83c1423eea2e6bf108fefc5721e7078aef:create

create or replace force editionable view halodb.vw_gom_custom_reports_worksheet_pivot_agg (
    id,
    pivot_id,
    display_seq,
    function_name,
    column_name,
    db_column_name,
    column_label,
    format_mask,
    display_sum,
    created_on,
    created_by,
    updated_on,
    updated_by,
    security_group_id,
    analysis_id,
    entity_id
) as
    select
        src.id,
        src.pivot_id,
        src.display_seq,
        src.function_name,
        src.column_name,
        src.db_column_name,
        src.column_label,
        src.format_mask,
        src.display_sum,
        src.created_on,
        src.created_by,
        src.updated_on,
        src.updated_by,
        src.security_group_id,
        src.analysis_id,
        src.entity_id
    from
        halodb.gom_custom_reports_worksheet_pivot_agg src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

