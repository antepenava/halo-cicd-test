-- liquibase formatted sql
-- changeset HALODB:1764329907646 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_template_parameters_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_template_parameters_load.sql:null:0eb1e651539d71b59e2b919298b420afada9b539:create

create or replace force editionable view halodb.vw_gom_template_parameters_load (
    id,
    template_id,
    template_placeholder,
    placeholder_type,
    placeholder_data,
    placeholder_ir_region_id,
    placeholder_ir_page_id,
    placeholder_ir_saved_report,
    placeholder_ir_parameters,
    last_modified_date,
    entity_id,
    placeholder_level
) as
    select
        id,
        template_id,
        template_placeholder,
        placeholder_type,
        placeholder_data,
        placeholder_ir_region_id,
        placeholder_ir_page_id,
        placeholder_ir_saved_report,
        placeholder_ir_parameters,
        last_modified_date,
        entity_id,
        placeholder_level
    from
        halodb.gom_template_parameters_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

