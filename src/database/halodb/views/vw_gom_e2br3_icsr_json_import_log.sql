create or replace force editionable view halodb.vw_gom_e2br3_icsr_json_import_log (
    record_date,
    type,
    module,
    data,
    entertprise_id,
    entity_id
) as
    select
        record_date,
        type,
        module,
        data,
        entertprise_id,
        src.entity_id
    from
        halodb.gom_e2br3_icsr_json_import_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"7074581c6af8fddf52cd30706235ad9c4bb271bd","type":"VIEW","name":"VW_GOM_E2BR3_ICSR_JSON_IMPORT_LOG","schemaName":"HALODB","sxml":""}