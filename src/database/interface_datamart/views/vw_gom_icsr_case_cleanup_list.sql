create or replace force editionable view interface_datamart.vw_gom_icsr_case_cleanup_list (
    master_id,
    version,
    source_rowid
) as
    select
        src.master_id,
        src.version,
        src.rowid as source_rowid
    from
        halodb.vw_gom_icsr_case_cleanup_list src;


-- sqlcl_snapshot {"hash":"763a2851b3b58d0767c411ea39c6205fd35a992a","type":"VIEW","name":"VW_GOM_ICSR_CASE_CLEANUP_LIST","schemaName":"INTERFACE_DATAMART","sxml":""}