create or replace force editionable view halodb.vw_gom_attachment_delete_log (
    pk,
    gom_attachment_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_attachment_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_attachment_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"600ec8dc9b2876f19b4799ff783ce2cb7a4a3378","type":"VIEW","name":"VW_GOM_ATTACHMENT_DELETE_LOG","schemaName":"HALODB","sxml":""}