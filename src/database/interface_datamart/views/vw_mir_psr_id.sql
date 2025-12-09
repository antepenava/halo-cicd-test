create or replace force editionable view interface_datamart.vw_mir_psr_id (
    mir_psr_id_id,
    mir_admin_info_id,
    psrid_value,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_psr_id_id,
        src.mir_admin_info_id,
        src.psrid_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_psr_id src;


-- sqlcl_snapshot {"hash":"f8f22f26c6a0ca0ffb456843ee5ab7eb89c63e1e","type":"VIEW","name":"VW_MIR_PSR_ID","schemaName":"INTERFACE_DATAMART","sxml":""}