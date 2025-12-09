create or replace force editionable view interface_datamart.vw_mir_pmcfpmpf_id_delete_log (
    pk,
    mir_pmcfpmpf_id_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_pmcfpmpf_id_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_pmcfpmpf_id_delete_log src;


-- sqlcl_snapshot {"hash":"7f73b3cb60766218ef7ba0170a97cb572d2af698","type":"VIEW","name":"VW_MIR_PMCFPMPF_ID_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}