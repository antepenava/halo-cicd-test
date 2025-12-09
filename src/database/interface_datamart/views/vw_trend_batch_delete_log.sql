create or replace force editionable view interface_datamart.vw_trend_batch_delete_log (
    pk,
    session_id,
    trend_batch_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.session_id,
        src.trend_batch_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_trend_batch_delete_log src;


-- sqlcl_snapshot {"hash":"32a82e44f5ce1dd51ca9479c19ebc206092c3759","type":"VIEW","name":"VW_TREND_BATCH_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}