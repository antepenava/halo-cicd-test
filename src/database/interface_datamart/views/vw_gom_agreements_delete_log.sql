create or replace force editionable view interface_datamart.vw_gom_agreements_delete_log (
    pk,
    gom_agreements_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_agreements_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_agreements_delete_log src;


-- sqlcl_snapshot {"hash":"3e344b23d6d3a8923317420bf887dad4fec71082","type":"VIEW","name":"VW_GOM_AGREEMENTS_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}