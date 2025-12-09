create or replace force editionable view interface_datamart.vw_whodd_crt_jp_generic_names (
    whodd_crt_jp_generic_names_id,
    whodd_c_version_id,
    drug_code,
    generic_name,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_crt_jp_generic_names_id,
        src.whodd_crt_jp_version_id,
        src.drug_code,
        src.generic_name,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_crt_jp_generic_names src;


-- sqlcl_snapshot {"hash":"d81d2daa5d58e30e678e96f37e1d983a59c71acf","type":"VIEW","name":"VW_WHODD_CRT_JP_GENERIC_NAMES","schemaName":"INTERFACE_DATAMART","sxml":""}