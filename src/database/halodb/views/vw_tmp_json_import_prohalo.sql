create or replace force editionable view halodb.vw_tmp_json_import_prohalo (
    date_start,
    json_data
) as
    select
        date_start,
        json_data
    from
        halodb.tmp_json_import_prohalo
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"fd269ea76255980983210e3491cdb0150bf483ff","type":"VIEW","name":"VW_TMP_JSON_IMPORT_PROHALO","schemaName":"HALODB","sxml":""}