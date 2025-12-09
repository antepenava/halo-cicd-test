create or replace force editionable view halodb.vw_whodd_b_link_korea_version (
    whodd_b_link_korea_version_id,
    version,
    short_version,
    version_date_number,
    last_modified_date
) as
    select
        src.whodd_b_link_korea_version_id,
        src.version,
        src.short_version,
        src.version_date_number,
        src.last_modified_date
    from
        halodb.whodd_b_link_korea_version src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"5175cf70a16f40519c0d03662bd356b15efbd71c","type":"VIEW","name":"VW_WHODD_B_LINK_KOREA_VERSION","schemaName":"HALODB","sxml":""}