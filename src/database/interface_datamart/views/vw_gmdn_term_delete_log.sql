create or replace force editionable view interface_datamart.vw_gmdn_term_delete_log (
    pk,
    gmdn_term_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gmdn_term_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gmdn_term_delete_log src;


-- sqlcl_snapshot {"hash":"8d15383c77b21335706e439c12fe06dfe0a52e19","type":"VIEW","name":"VW_GMDN_TERM_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}