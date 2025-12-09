create or replace force editionable view halodb.vw_gom_e2br3_d_8_r_substance_delete_log (
    pk,
    gom_e2br3_d_8_r_substance_id,
    master_id,
    revision,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_8_r_substance_id,
        src.master_id,
        src.revision,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_e2br3_d_8_r_substance_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"8549334d6d777c2ff16993abb09ca74436cfb4eb","type":"VIEW","name":"VW_GOM_E2BR3_D_8_R_SUBSTANCE_DELETE_LOG","schemaName":"HALODB","sxml":""}