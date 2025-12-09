create or replace force editionable view halodb.vw_adr_safety_report_field_delete_log (
    pk,
    adr_safety_report_field_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.adr_safety_report_field_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.adr_safety_report_field_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"be746784bd191064f748012414f178618d00ae19","type":"VIEW","name":"VW_ADR_SAFETY_REPORT_FIELD_DELETE_LOG","schemaName":"HALODB","sxml":""}