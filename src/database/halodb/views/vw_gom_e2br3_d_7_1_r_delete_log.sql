create or replace force editionable view halodb.vw_gom_e2br3_d_7_1_r_delete_log (
    pk,
    gom_e2br3_d_7_1_r_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_7_1_r_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_e2br3_d_7_1_r_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"36d6dd992a44d2bc6fa7171d4620605e2e92cc22","type":"VIEW","name":"VW_GOM_E2BR3_D_7_1_R_DELETE_LOG","schemaName":"HALODB","sxml":""}