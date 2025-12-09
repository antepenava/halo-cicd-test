-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329958635 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_custom_reports_worksheet_pivot_sort.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_custom_reports_worksheet_pivot_sort.sql:null:d092eb75a780a26a8c2d42679f765b5cdb6b3c32:create

create or replace force editionable view interface_datamart.vw_gom_custom_reports_worksheet_pivot_sort (
    id,
    analysis_id,
    pivot_id,
    security_group_id,
    created_by,
    created_on,
    sort_column_name,
    sort_direction,
    sort_seq,
    updated_by,
    updated_on,
    source_rowid
) as
    select
        src.id,
        src.analysis_id,
        src.pivot_id,
        src.security_group_id,
        src.created_by,
        src.created_on,
        src.sort_column_name,
        src.sort_direction,
        src.sort_seq,
        src.updated_by,
        src.updated_on,
        src.rowid as source_rowid
    from
        halodb.vw_gom_custom_reports_worksheet_pivot_sort src;

