create or replace force editionable view halodb.vw_whodd_crt_jp_generic_names (
    whodd_crt_jp_generic_names_id,
    whodd_crt_jp_version_id,
    drug_code,
    generic_name,
    language_code,
    last_modified_date
) as
    select
        src.whodd_crt_jp_generic_names_id,
        src.whodd_crt_jp_version_id,
        src.drug_code,
        src.generic_name,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_crt_jp_generic_names src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"ef11ba1f33b3b599e4d55fcc3032c70633e6f28e","type":"VIEW","name":"VW_WHODD_CRT_JP_GENERIC_NAMES","schemaName":"HALODB","sxml":""}