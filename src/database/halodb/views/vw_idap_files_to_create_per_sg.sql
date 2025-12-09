create or replace force editionable view halodb.vw_idap_files_to_create_per_sg (
    file_type,
    file_type_description,
    filename_prefix,
    file_extension,
    process_order
) as
    select
        src.file_type,
        src.file_type_description,
        src.filename_prefix,
        src.file_extension,
        src.process_order
    from
        halodb.idap_files_to_create_per_sg src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"cc951ae670450882d1d159a5ae1d2fc89642b1c2","type":"VIEW","name":"VW_IDAP_FILES_TO_CREATE_PER_SG","schemaName":"HALODB","sxml":""}