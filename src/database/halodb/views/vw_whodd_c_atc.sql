create or replace force editionable view halodb.vw_whodd_c_atc (
    whodd_c_atc_id,
    whodd_c_version_id,
    atc_code,
    parent_atc_code,
    atc_level,
    atc_text,
    count_mp,
    count_mp_cum,
    language_code,
    last_modified_date
) as
    select
        src.whodd_c_atc_id,
        src.whodd_c_version_id,
        src.atc_code,
        src.parent_atc_code,
        src.atc_level,
        src.atc_text,
        src.count_mp,
        src.count_mp_cum,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_c_atc src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"1af84560982589716e8b7795ed61665a6ab770dc","type":"VIEW","name":"VW_WHODD_C_ATC","schemaName":"HALODB","sxml":""}