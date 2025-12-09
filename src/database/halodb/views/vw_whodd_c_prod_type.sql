create or replace force editionable view halodb.vw_whodd_c_prod_type (
    whodd_c_prod_type_id,
    whodd_c_version_id,
    prd_type_id,
    prd_text,
    language_code,
    last_modified_date
) as
    select
        src.whodd_c_prod_type_id,
        src.whodd_c_version_id,
        src.prd_type_id,
        src.prd_text,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_c_prod_type src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"a57191f8fbaa13f26b9740a2021d10925a937783","type":"VIEW","name":"VW_WHODD_C_PROD_TYPE","schemaName":"HALODB","sxml":""}