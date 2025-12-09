create or replace force editionable view interface_datamart.vw_icsr_case_cleanup_list (
    master_id,
    version,
    source_rowid
) as
    select
        src.master_id,
        src.version,
        src.rowid as source_rowid
    from
        halodb.vw_icsr_case_cleanup_list src;


-- sqlcl_snapshot {"hash":"f84b39bcac3b2fa9c8cb48ecf5f99106142ae6d7","type":"VIEW","name":"VW_ICSR_CASE_CLEANUP_LIST","schemaName":"INTERFACE_DATAMART","sxml":""}