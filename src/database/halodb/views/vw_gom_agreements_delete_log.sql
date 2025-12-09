create or replace force editionable view halodb.vw_gom_agreements_delete_log (
    pk,
    gom_agreements_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_agreements_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_agreements_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"0c6fb3bd10cabc987b1a1253e8cbb79b9cbf8dd3","type":"VIEW","name":"VW_GOM_AGREEMENTS_DELETE_LOG","schemaName":"HALODB","sxml":""}