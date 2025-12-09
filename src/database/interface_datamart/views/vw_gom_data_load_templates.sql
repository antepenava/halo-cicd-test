create or replace force editionable view interface_datamart.vw_gom_data_load_templates (
    gom_data_load_templates_id,
    gom_dl_map_name,
    gom_dl_map_source_field,
    gom_dl_map_target_item_name,
    gom_dl_map_target_page,
    gom_dl_map_target_field_value,
    gom_dl_col_name,
    gom_dl_page_imp_id,
    last_modified_date,
    source_rowid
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
        src.rowid as source_rowid
    from
        halodb.vw_gom_data_load_templates src;


-- sqlcl_snapshot {"hash":"d4d7f5527b51eb3b89e91d21cffdc8e5d34492fd","type":"VIEW","name":"VW_GOM_DATA_LOAD_TEMPLATES","schemaName":"INTERFACE_DATAMART","sxml":""}