create or replace force editionable view interface_datamart.vw_adr_event_delete_log (
    pk,
    adr_event_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_e_id as adr_event_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_e_delete_log src;


-- sqlcl_snapshot {"hash":"08dd9f3bdd5ed3595a79046d786ea8884b368c2c","type":"VIEW","name":"VW_ADR_EVENT_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}