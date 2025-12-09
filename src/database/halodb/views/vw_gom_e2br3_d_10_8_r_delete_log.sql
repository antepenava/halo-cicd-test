create or replace force editionable view halodb.vw_gom_e2br3_d_10_8_r_delete_log (
    pk,
    gom_e2br3_d_10_8_r_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_10_8_r_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_e2br3_d_10_8_r_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"fb373603feb1df4e9a5c2024c166e5bc001858ad","type":"VIEW","name":"VW_GOM_E2BR3_D_10_8_R_DELETE_LOG","schemaName":"HALODB","sxml":""}