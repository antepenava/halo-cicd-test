create or replace force editionable view halodb.vw_argus_code_list_mapping (
    argus_code_list_id,
    argus_decode_context,
    argus_code,
    argus_display_value
) as
    select
        src.argus_code_list_id,
        src.argus_decode_context,
        src.argus_code,
        src.argus_display_value
    from
        halodb.argus_code_list_mapping src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"051aa3d11f220e95252bd9bd628ce8598af93b97","type":"VIEW","name":"VW_ARGUS_CODE_LIST_MAPPING","schemaName":"HALODB","sxml":""}