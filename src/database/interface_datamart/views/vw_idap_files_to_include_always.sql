create or replace force editionable view interface_datamart.vw_idap_files_to_include_always (
    file_name,
    file_content,
    mime_type,
    source_rowid
) as
    select
        src.file_name,
        src.file_content,
        src.mime_type,
        src.rowid as source_rowid
    from
        halodb.vw_idap_files_to_include_always src;


-- sqlcl_snapshot {"hash":"bcf1f629391d1ef6de706cf263646c40e30f7512","type":"VIEW","name":"VW_IDAP_FILES_TO_INCLUDE_ALWAYS","schemaName":"INTERFACE_DATAMART","sxml":""}