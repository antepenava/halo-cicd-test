create or replace force editionable view interface_datamart.vw_adr_test_delete_log (
    pk,
    adr_test_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_f_r_id as adr_test_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_f_r_delete_log src;


-- sqlcl_snapshot {"hash":"3abb309661d12514bc298d44a305f5e7a4803bf2","type":"VIEW","name":"VW_ADR_TEST_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}