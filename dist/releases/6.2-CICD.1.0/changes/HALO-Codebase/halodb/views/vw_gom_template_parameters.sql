-- liquibase formatted sql
-- changeset HALODB:1764329907525 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_template_parameters.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_template_parameters.sql:null:f395a7313f181b6d28422623271e5750638b86d6:create

create or replace force editionable view halodb.vw_gom_template_parameters (
    id,
    template_id,
    template_placeholder,
    placeholder_type,
    placeholder_data,
    placeholder_ir_region_id,
    placeholder_ir_page_id,
    placeholder_ir_saved_report,
    placeholder_ir_parameters,
    placeholder_level,
    last_modified_date,
    entity_id,
    placeholder_requirements
) as
    select
        src.id,
        src.template_id,
        src.template_placeholder,
        src.placeholder_type,
        src.placeholder_data,
        src.placeholder_ir_region_id,
        src.placeholder_ir_page_id,
        src.placeholder_ir_saved_report,
        src.placeholder_ir_parameters,
        src.placeholder_level,
        src.last_modified_date,
        src.entity_id,
        src.placeholder_requirements
    from
        halodb.gom_template_parameters src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

