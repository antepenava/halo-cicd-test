create or replace force editionable view halodb.vw_gom_capa_x_group_delete_log (
    pk,
    gom_capa_x_group_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_capa_x_group_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_capa_x_group_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"9a52834336500bd0a48e42da0e613a0199d98201","type":"VIEW","name":"VW_GOM_CAPA_X_GROUP_DELETE_LOG","schemaName":"HALODB","sxml":""}