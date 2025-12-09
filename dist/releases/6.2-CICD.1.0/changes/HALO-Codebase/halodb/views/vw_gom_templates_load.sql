-- liquibase formatted sql
-- changeset HALODB:1764329907840 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_templates_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_templates_load.sql:null:f26d1c0638fc86d8095c5e7ff371dd49b1d56128:create

create or replace force editionable view halodb.vw_gom_templates_load (
    id,
    filename,
    process_id,
    workflow_id,
    template_name,
    modified,
    modified_by,
    template,
    type_id,
    last_modified_date,
    entity_id,
    nullified_date
) as
    select
        id,
        filename,
        process_id,
        workflow_id,
        template_name,
        modified,
        modified_by,
        template,
        type_id,
        last_modified_date,
        entity_id,
        nullified_date
    from
        halodb.gom_templates_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

