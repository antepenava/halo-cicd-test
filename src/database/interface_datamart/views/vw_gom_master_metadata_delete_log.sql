create or replace force editionable view interface_datamart.vw_gom_master_metadata_delete_log (
    pk,
    gom_master_metadata_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_master_metadata_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_master_metadata_delete_log src;


-- sqlcl_snapshot {"hash":"747c990390d73b039a3192d1f62c67a1a8c0a063","type":"VIEW","name":"VW_GOM_MASTER_METADATA_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}