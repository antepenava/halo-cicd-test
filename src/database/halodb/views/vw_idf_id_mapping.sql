create or replace force editionable view halodb.vw_idf_id_mapping (
    idf_id_mapping_id,
    dddrcode,
    idfcode,
    who_dde_hd,
    loaded_timestamp,
    last_modified_date
) as
    select
        src.idf_id_mapping_id,
        src.dddrcode,
        src.idfcode,
        src.who_dde_hd,
        src.loaded_timestamp,
        src.last_modified_date
    from
        halodb.idf_id_mapping src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"f5191ffa43472b2e4dacab8407443240241ebd8f","type":"VIEW","name":"VW_IDF_ID_MAPPING","schemaName":"HALODB","sxml":""}