create or replace force editionable view interface_datamart.vw_adr_study_delete_log (
    pk,
    adr_study_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_c_5_1_r_id as adr_study_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_c_5_1_r_delete_log src;


-- sqlcl_snapshot {"hash":"880f9c4df6f0391f33c4c45699d10c6f8579d1e2","type":"VIEW","name":"VW_ADR_STUDY_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}