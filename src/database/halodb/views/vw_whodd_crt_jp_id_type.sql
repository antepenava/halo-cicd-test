create or replace force editionable view halodb.vw_whodd_crt_jp_id_type (
    whodd_crt_jp_id_type_id,
    whodd_crt_jp_version_id,
    id_mapping_type,
    description,
    language_code,
    last_modified_date
) as
    select
        src.whodd_crt_jp_id_type_id,
        src.whodd_crt_jp_version_id,
        src.id_mapping_type,
        src.description,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_crt_jp_id_type src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"21f2d06273df42c84756aeacbb2947363e139c8d","type":"VIEW","name":"VW_WHODD_CRT_JP_ID_TYPE","schemaName":"HALODB","sxml":""}