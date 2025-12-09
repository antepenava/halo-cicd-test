create or replace force editionable view halodb.vw_mir_contact_info_reporter_delete_log (
    pk,
    mir_contact_info_reporter_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_contact_info_reporter_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_contact_info_reporter_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"5f641c9b9e9110e508e4bbecaf5e8515101638ca","type":"VIEW","name":"VW_MIR_CONTACT_INFO_REPORTER_DELETE_LOG","schemaName":"HALODB","sxml":""}