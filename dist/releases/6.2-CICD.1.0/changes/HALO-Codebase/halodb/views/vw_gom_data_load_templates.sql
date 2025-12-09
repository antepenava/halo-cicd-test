-- liquibase formatted sql
-- changeset HALODB:1764329890554 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_data_load_templates.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_data_load_templates.sql:null:de1ccf2b82234ccafe2d6296d05add2a340f36e1:create

create or replace force editionable view halodb.vw_gom_data_load_templates (
    gom_data_load_templates_id,
    gom_dl_map_name,
    gom_dl_map_source_field,
    gom_dl_map_target_item_name,
    gom_dl_map_target_page,
    gom_dl_map_target_field_value,
    gom_dl_col_name,
    gom_dl_page_imp_id,
    last_modified_date,
    entity_id
) as
    select
        src.gom_data_load_templates_id,
        src.gom_dl_map_name,
        src.gom_dl_map_source_field,
        src.gom_dl_map_target_item_name,
        src.gom_dl_map_target_page,
        src.gom_dl_map_target_field_value,
        src.gom_dl_col_name,
        src.gom_dl_page_imp_id,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_data_load_templates src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

