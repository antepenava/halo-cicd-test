create or replace force editionable view interface_datamart.vw_adr_reporter_comments_delete_log (
    pk,
    adr_reporter_comments_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_h_5_r_id as adr_reporter_comments_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_h_5_r_delete_log src;


-- sqlcl_snapshot {"hash":"bbccbb7971d7cd23117a3fcf6238435a7053175f","type":"VIEW","name":"VW_ADR_REPORTER_COMMENTS_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}