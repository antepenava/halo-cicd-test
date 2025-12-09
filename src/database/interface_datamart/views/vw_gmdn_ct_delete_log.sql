create or replace force editionable view interface_datamart.vw_gmdn_ct_delete_log (
    pk,
    gmdn_ct_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gmdn_ct_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gmdn_ct_delete_log src;


-- sqlcl_snapshot {"hash":"979d79cce084f9c518af4b4776633fe4032a0fd5","type":"VIEW","name":"VW_GMDN_CT_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}