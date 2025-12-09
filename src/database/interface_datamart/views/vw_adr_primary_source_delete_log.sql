create or replace force editionable view interface_datamart.vw_adr_primary_source_delete_log (
    pk,
    adr_primary_source_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_c_2_r_id as adr_primary_source_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_c_2_r_delete_log src;


-- sqlcl_snapshot {"hash":"e08d2879e34d76f05dab52a8ce5e2798e5ef0ab2","type":"VIEW","name":"VW_ADR_PRIMARY_SOURCE_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}