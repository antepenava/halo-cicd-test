create or replace force editionable view halodb.vw_whodd_c_organization (
    whodd_c_organization_id,
    whodd_c_version_id,
    organization_id,
    name,
    country_code,
    language_code,
    last_modified_date
) as
    select
        src.whodd_c_organization_id,
        src.whodd_c_version_id,
        src.organization_id,
        src.name,
        src.country_code,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_c_organization src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"9e94e86dc14928b0cd2e531bfc1e26b1537c833e","type":"VIEW","name":"VW_WHODD_C_ORGANIZATION","schemaName":"HALODB","sxml":""}