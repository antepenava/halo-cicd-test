create or replace force editionable view interface_datamart.vw_gom_orgentities_delete_log (
    pk,
    gom_orgentities_id,
    session_id,
    revision,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_orgentities_id,
        src.session_id,
        src.revision,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_orgentities_delete_log src;


-- sqlcl_snapshot {"hash":"36c3eca731db29ebfce5adbd820463407cb4062e","type":"VIEW","name":"VW_GOM_ORGENTITIES_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}