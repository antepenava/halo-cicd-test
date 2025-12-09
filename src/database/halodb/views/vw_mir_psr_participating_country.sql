create or replace force editionable view halodb.vw_mir_psr_participating_country (
    mir_psr_participating_country_id,
    mir_psr_id,
    country_value,
    last_modified_date
) as
    select
        src.mir_psr_participating_country_id,
        src.mir_psr_id,
        src.country_value,
        src.last_modified_date
    from
        halodb.mir_psr_participating_country src
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"81a5da8e1391c445cf0708a54c6257525ff6ffad","type":"VIEW","name":"VW_MIR_PSR_PARTICIPATING_COUNTRY","schemaName":"HALODB","sxml":""}