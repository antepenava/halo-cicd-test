create or replace force editionable view halodb.vw_openfda_json (
    id,
    fetched_at,
    result
) as
    select
        id,
        fetched_at,
        result
    from
        halodb.openfda_json
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"19cb54a6d675fa320fa0b4a1b1dd91ce3fa80e88","type":"VIEW","name":"VW_OPENFDA_JSON","schemaName":"HALODB","sxml":""}