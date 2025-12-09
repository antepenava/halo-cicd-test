create or replace force editionable view interface_datamart.vw_gom_orgentity_x_study_delete_log (
    pk,
    gom_orgentity_x_study_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_orgentity_x_study_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_orgentity_x_study_delete_log src;


-- sqlcl_snapshot {"hash":"edffea83bc6d920d7fcf784d24faca04b8ff162b","type":"VIEW","name":"VW_GOM_ORGENTITY_X_STUDY_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}