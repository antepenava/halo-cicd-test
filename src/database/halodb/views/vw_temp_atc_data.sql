create or replace force editionable view halodb.vw_temp_atc_data (
    drug_code_l5,
    whodd_c_version_id,
    entity_id,
    whodrug_version,
    atc_code,
    atc_text
) as
    select
        drug_code_l5,
        whodd_c_version_id,
        entity_id,
        whodrug_version,
        atc_code,
        atc_text
    from
        halodb.temp_atc_data src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('HALO_CTX', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"7313964cf8ec053bb89dc25c8de1027141b0ee6e","type":"VIEW","name":"VW_TEMP_ATC_DATA","schemaName":"HALODB","sxml":""}