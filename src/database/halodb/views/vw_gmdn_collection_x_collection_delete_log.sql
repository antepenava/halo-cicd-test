create or replace force editionable view halodb.vw_gmdn_collection_x_collection_delete_log (
    pk,
    gmdn_collection_x_collection_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        gmdn_collection_x_collection_id,
   --SRC.COLLECTION_ID,
   --SRC.COLLECTION_REVISION,
   --SRC.GMDN_COLLECTION,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gmdn_collection_x_collection_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"817694acb089d2bbd3f4e620de27d20b6d2f4ebd","type":"VIEW","name":"VW_GMDN_COLLECTION_X_COLLECTION_DELETE_LOG","schemaName":"HALODB","sxml":""}