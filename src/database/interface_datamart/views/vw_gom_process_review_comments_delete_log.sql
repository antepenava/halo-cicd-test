create or replace force editionable view interface_datamart.vw_gom_process_review_comments_delete_log (
    pk,
    gom_process_review_comments_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_process_review_comments_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_process_review_comments_delete_log src;


-- sqlcl_snapshot {"hash":"81d07d8181c7ae457df710f11d138384d01a2015","type":"VIEW","name":"VW_GOM_PROCESS_REVIEW_COMMENTS_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}