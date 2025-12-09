create or replace force editionable view interface_datamart.vw_import_qmsdocs_temp_audit (
    training_id,
    audit_seq,
    old_new,
    audit_user,
    audit_timestamp,
    name,
    version,
    process,
    valid_from,
    owner,
    source_rowid
) as
    select
        src.training_id,
        src.audit_seq,
        src.old_new,
        src.audit_user,
        src.audit_timestamp,
        src.name,
        src.version,
        src.process,
        src.valid_from,
        src.owner,
        src.rowid as source_rowid
    from
        halodb.vw_import_qmsdocs_temp_audit src;


-- sqlcl_snapshot {"hash":"276701b7ff617917a3394816fa75f7032f74d40a","type":"VIEW","name":"VW_IMPORT_QMSDOCS_TEMP_AUDIT","schemaName":"INTERFACE_DATAMART","sxml":""}