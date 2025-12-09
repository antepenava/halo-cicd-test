create or replace force editionable view halodb.vw_idap_files_to_include_always (
    file_name,
    mime_type,
    file_content
) as
    select
        file_name,
        mime_type,
        file_content
    from
        halodb.idap_files_to_include_always src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"cd708ab56fb5f3077bbeb2743c03344d5ebdb1fa","type":"VIEW","name":"VW_IDAP_FILES_TO_INCLUDE_ALWAYS","schemaName":"HALODB","sxml":""}