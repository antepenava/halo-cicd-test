create or replace force editionable view halodb.vw_gom_halo_api (
    gom_halo_api_id,
    api_module,
    api_group,
    api_endpoint,
    api_method,
    mastered,
    enabled,
    source_code,
    last_modified_date,
    entity_id
) as
    select
        src.gom_halo_api_id,
        src.api_module,
        src.api_group,
        src.api_endpoint,
        src.api_method,
        src.mastered,
        src.enabled,
        src.source_code,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_halo_api src;


-- sqlcl_snapshot {"hash":"bfc0ade0771fb8c67b08e2770b183b5333701319","type":"VIEW","name":"VW_GOM_HALO_API","schemaName":"HALODB","sxml":""}