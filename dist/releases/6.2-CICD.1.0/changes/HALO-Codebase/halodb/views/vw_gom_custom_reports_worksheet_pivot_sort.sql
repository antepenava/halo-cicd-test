-- liquibase formatted sql
-- changeset HALODB:1764329890198 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_custom_reports_worksheet_pivot_sort.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_custom_reports_worksheet_pivot_sort.sql:null:35111d1c4cd709afe160ed07c27eb661d61341e6:create

create or replace force editionable view halodb.vw_gom_custom_reports_worksheet_pivot_sort (
    id,
    pivot_id,
    sort_seq,
    sort_column_name,
    sort_direction,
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
        pivot_id,
        sort_seq,
        sort_column_name,
        sort_direction,
        created_on,
        created_by,
        updated_on,
        updated_by,
        security_group_id,
        analysis_id,
        src.entity_id
    from
        halodb.gom_custom_reports_worksheet_pivot_sort src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

