create or replace force editionable view interface_datamart.vw_adr_literature_ref_delete_log (
    pk,
    adr_literature_ref_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_c_4_r_id as adr_literature_ref_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_c_4_r_delete_log src;


-- sqlcl_snapshot {"hash":"dfe43324a83ae5ddceaa667b906ffe662f46451d","type":"VIEW","name":"VW_ADR_LITERATURE_REF_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}