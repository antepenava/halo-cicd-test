create or replace force editionable view halodb.vw_whodd_b_version (
    whodd_b_version_id,
    version,
    short_version,
    language_code,
    version_date_number,
    last_modified_date
) as
    select
        src.whodd_b_version_id,
        src.version,
        src.short_version,
        src.language_code,
        src.version_date_number,
        src.last_modified_date
    from
        halodb.whodd_b_version src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"368d72855b50ca77dc1aaa0674fc2afbb0339d4a","type":"VIEW","name":"VW_WHODD_B_VERSION","schemaName":"HALODB","sxml":""}