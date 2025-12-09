create or replace force editionable view halodb.vw_gom_rca_capa_delete_log (
    pk,
    gom_rca_capa_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_rca_capa_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_rca_capa_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"7418c9cb1d69671ee41f380b290c895701f1be42","type":"VIEW","name":"VW_GOM_RCA_CAPA_DELETE_LOG","schemaName":"HALODB","sxml":""}