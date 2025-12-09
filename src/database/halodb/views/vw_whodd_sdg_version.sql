create or replace force editionable view halodb.vw_whodd_sdg_version (
    whodd_sdg_version_id,
    version,
    short_version,
    language_code,
    version_date_number,
    last_modified_date
) as
    select
        src.whodd_sdg_version_id,
        src.version,
        src.short_version,
        src.language_code,
        src.version_date_number,
        src.last_modified_date
    from
        halodb.whodd_sdg_version src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"bd8d023e9f16644d6741c8af988c4b2f9e5be44d","type":"VIEW","name":"VW_WHODD_SDG_VERSION","schemaName":"HALODB","sxml":""}