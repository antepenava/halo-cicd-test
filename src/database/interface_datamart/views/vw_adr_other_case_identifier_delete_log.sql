create or replace force editionable view interface_datamart.vw_adr_other_case_identifier_delete_log (
    pk,
    adr_other_case_identifier_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_c_1_9_1_r_id as adr_other_case_identifier_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_c_1_9_1_r_delete_log src;


-- sqlcl_snapshot {"hash":"18208e72cea23dca72a7586722b97aee937861b5","type":"VIEW","name":"VW_ADR_OTHER_CASE_IDENTIFIER_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}