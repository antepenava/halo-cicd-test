create or replace force editionable view interface_datamart.vw_whodd_crt_jp_id_type (
    whodd_crt_jp_id_type_id,
    whodd_c_version_id,
    id_mapping_type,
    description,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_crt_jp_id_type_id,
        src.whodd_crt_jp_version_id,
        src.id_mapping_type,
        src.description,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_crt_jp_id_type src;


-- sqlcl_snapshot {"hash":"1137e3d09588be64dcd165c40153154d92f6eaa8","type":"VIEW","name":"VW_WHODD_CRT_JP_ID_TYPE","schemaName":"INTERFACE_DATAMART","sxml":""}