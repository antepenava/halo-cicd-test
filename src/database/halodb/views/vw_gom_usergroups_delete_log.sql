create or replace force editionable view halodb.vw_gom_usergroups_delete_log (
    pk,
    gom_usergroups_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_usergroups_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_usergroups_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"bba9148b88c5715380b5aa17fd967b630ae7010d","type":"VIEW","name":"VW_GOM_USERGROUPS_DELETE_LOG","schemaName":"HALODB","sxml":""}