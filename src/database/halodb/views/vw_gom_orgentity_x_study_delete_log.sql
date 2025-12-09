create or replace force editionable view halodb.vw_gom_orgentity_x_study_delete_log (
    pk,
    gom_orgentity_x_study_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_orgentity_x_study_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_orgentity_x_study_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"a6066ff241cfdc95d460d4b447cec640b5343309","type":"VIEW","name":"VW_GOM_ORGENTITY_X_STUDY_DELETE_LOG","schemaName":"HALODB","sxml":""}