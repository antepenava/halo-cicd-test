-- liquibase formatted sql
-- changeset HALODB:1764329889454 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_custom_report_analysis.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_custom_report_analysis.sql:null:acd3352da76604b802777f914c15eb4527de2694:create

create or replace force editionable view halodb.vw_gom_custom_report_analysis (
    id,
    name,
    description,
    flow_id,
    page_id,
    master_id,
    revision,
    is_default,
    application_user,
    created_date,
    created_by,
    last_modified_date,
    last_modified_by,
    frequency_id,
    entity_id
) as
    select
        id,
        name,
        description,
        flow_id,
        page_id,
        master_id,
        revision,
        is_default,
        application_user,
        created_date,
        created_by,
        last_modified_date,
        last_modified_by,
        frequency_id,
        entity_id
    from
        halodb.gom_custom_report_analysis src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

