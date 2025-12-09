create or replace force editionable view interface_datamart.vw_halo_bot_log (
    id,
    end_time,
    error_desc,
    parallel_job,
    start_time,
    source_rowid
) as
    select
        src.id,
        src.end_time,
        src.error_desc,
        src.parallel_job,
        src.start_time,
        src.rowid as source_rowid
    from
        halodb.vw_halo_bot_log src;


-- sqlcl_snapshot {"hash":"fe1fb67f4f497af7f777897d1c9cac42ea33f803","type":"VIEW","name":"VW_HALO_BOT_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}