create or replace force editionable view halodb.vw_whodd_c_version (
    whodd_c_version_id,
    version,
    short_version,
    language_code,
    version_date_number,
    last_modified_date
) as
    select
        src.whodd_c_version_id,
        src.version,
        src.short_version,
        src.language_code,
        src.version_date_number,
        src.last_modified_date
    from
        halodb.whodd_c_version src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"7388fa6453f97de3ffc933c5148a666be0fa0854","type":"VIEW","name":"VW_WHODD_C_VERSION","schemaName":"HALODB","sxml":""}