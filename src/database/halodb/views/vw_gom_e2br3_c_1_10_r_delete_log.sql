create or replace force editionable view halodb.vw_gom_e2br3_c_1_10_r_delete_log (
    pk,
    gom_e2br3_c_1_10_r_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_c_1_10_r_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_e2br3_c_1_10_r_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"6034acad96b1198a05018dceb6b02a1dda385c4e","type":"VIEW","name":"VW_GOM_E2BR3_C_1_10_R_DELETE_LOG","schemaName":"HALODB","sxml":""}