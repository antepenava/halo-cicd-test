create or replace force editionable view halodb.vw_gom_custom_reports_worksheet_pivot (
    id,
    flow_id,
    page_id,
    worksheet_id,
    report_id,
    pivot_columns,
    row_columns,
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
        pivot_columns,
        row_columns,
        created_on,
        created_by,
        updated_on,
        updated_by,
        security_group_id,
        analysis_id,
        src.entity_id
    from
        halodb.gom_custom_reports_worksheet_pivot src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"d66696a46c439fe451475a7cc7c59449ded80cf6","type":"VIEW","name":"VW_GOM_CUSTOM_REPORTS_WORKSHEET_PIVOT","schemaName":"HALODB","sxml":""}