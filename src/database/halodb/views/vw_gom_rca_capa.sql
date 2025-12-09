create or replace force editionable view halodb.vw_gom_rca_capa (
    id,
    master_id,
    revision,
    rca_narrative,
    capa_narrative,
    reviewed_flag,
    rca_conducted_flag,
    last_modified_date,
    entity_id
) as
    select
        id,
        master_id,
        revision,
        rca_narrative,
        capa_narrative,
        reviewed_flag,
        rca_conducted_flag,
        last_modified_date,
        src.entity_id
    from
        halodb.gom_rca_capa src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"99f3d3b7fa963aec1727f4a2722b4f141cc8e2d2","type":"VIEW","name":"VW_GOM_RCA_CAPA","schemaName":"HALODB","sxml":""}