create or replace force editionable view interface_datamart.vw_imdrf_delete_log (
    pk,
    imdrf_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.imdrf_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_imdrf_delete_log src;


-- sqlcl_snapshot {"hash":"a64e4a3a8fc9fb111a11197972c0e526cbb28749","type":"VIEW","name":"VW_IMDRF_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}