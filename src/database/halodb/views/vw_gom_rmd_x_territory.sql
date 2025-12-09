create or replace force editionable view halodb.vw_gom_rmd_x_territory (
    rxt_id,
    rxt_rmdid,
    rxt_territoryid,
    rmd_revision,
    last_modified_date,
    entity_id
) as
    select
        src.rxt_id,
        src.rxt_rmdid,
        src.rxt_territoryid,
        src.rmd_revision,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_rmd_x_territory src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"3ee78e0cdaf282440e4ed2943ceeb73476824031","type":"VIEW","name":"VW_GOM_RMD_X_TERRITORY","schemaName":"HALODB","sxml":""}