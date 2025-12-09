create or replace force editionable view halodb.vw_gom_form_configuration (
    end_with,
    start_with,
    dataelement,
    coordinates,
    transformation,
    parent_ich_field,
    ich_field,
    logic,
    created_by,
    label,
    created_date,
    last_modified_date,
    height,
    id,
    width,
    form_id,
    entity_id
) as
    select
        end_with,
        start_with,
        dataelement,
        coordinates,
        transformation,
        parent_ich_field,
        ich_field,
        logic,
        created_by,
        label,
        created_date,
        last_modified_date,
        height,
        id,
        width,
        form_id,
        entity_id
    from
        halodb.gom_form_configuration src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"d734a4b9180fda7a7004ca461d86d7fdd2d54e18","type":"VIEW","name":"VW_GOM_FORM_CONFIGURATION","schemaName":"HALODB","sxml":""}