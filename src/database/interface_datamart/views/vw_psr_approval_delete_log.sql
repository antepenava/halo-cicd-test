create or replace force editionable view interface_datamart.vw_psr_approval_delete_log (
    pk,
    psr_approval_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.psr_approval_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_psr_approval_delete_log src;


-- sqlcl_snapshot {"hash":"29d7573c4208b0591627c675e8c7ac1f6279687a","type":"VIEW","name":"VW_PSR_APPROVAL_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}