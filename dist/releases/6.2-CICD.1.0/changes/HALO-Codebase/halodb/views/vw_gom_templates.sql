-- liquibase formatted sql
-- changeset HALODB:1764329907723 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_templates.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_templates.sql:null:ac93b066e43b87e580a1948a5d11e7c9dc69a3eb:create

create or replace force editionable view halodb.vw_gom_templates (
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
    nullified_date,
    entity_id
) as
    select
        src.id,
        src.filename,
        src.process_id,
        src.workflow_id,
        src.template_name,
        src.modified,
        src.modified_by,
        src.template,
        src.type_id,
        src.last_modified_date,
        src.nullified_date,
        src.entity_id
    from
        halodb.gom_templates src
    where
        ( src.entity_id = 1
          or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID') )
        and src.nullified_date is null;

