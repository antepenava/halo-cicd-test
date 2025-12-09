create or replace force editionable view interface_datamart.vw_gmdn_ct_x_term_delete_log (
    pk,
    gmdn_ct_x_term_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gmdn_ct_x_term_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gmdn_ct_x_term_delete_log src;


-- sqlcl_snapshot {"hash":"3a1a6526ad5976cb44311d091e1cddfac6f8b8a2","type":"VIEW","name":"VW_GMDN_CT_X_TERM_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}