create or replace force editionable view halodb.vw_gom_e2br3_g_k_10_r_delete_log (
    pk,
    gom_e2br3_g_k_10_r_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_g_k_10_r_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_e2br3_g_k_10_r_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"dc95e974867d76bd080ec42406272a64241d4d07","type":"VIEW","name":"VW_GOM_E2BR3_G_K_10_R_DELETE_LOG","schemaName":"HALODB","sxml":""}