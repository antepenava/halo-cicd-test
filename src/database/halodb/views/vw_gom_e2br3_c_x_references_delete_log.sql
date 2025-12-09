create or replace force editionable view halodb.vw_gom_e2br3_c_x_references_delete_log (
    pk,
    gom_e2br3_c_x_references_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_c_x_references_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_e2br3_c_x_references_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"f1e764ceca31a76e04c16b64473daa24c0a3cee8","type":"VIEW","name":"VW_GOM_E2BR3_C_X_REFERENCES_DELETE_LOG","schemaName":"HALODB","sxml":""}