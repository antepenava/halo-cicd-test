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


-- sqlcl_snapshot {"hash":"0eb1e651539d71b59e2b919298b420afada9b539","type":"VIEW","name":"VW_GOM_TEMPLATE_PARAMETERS_LOAD","schemaName":"HALODB","sxml":""}