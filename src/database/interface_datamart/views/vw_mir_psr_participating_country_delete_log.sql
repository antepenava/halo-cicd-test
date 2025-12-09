create or replace force editionable view interface_datamart.vw_mir_psr_participating_country_delete_log (
    pk,
    mir_psr_participating_country_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_psr_participating_country_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_psr_participating_country_delete_log src;


-- sqlcl_snapshot {"hash":"ae4cea51867b1138b1e7706704acd5bfb0f31240","type":"VIEW","name":"VW_MIR_PSR_PARTICIPATING_COUNTRY_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}