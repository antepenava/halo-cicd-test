create or replace force editionable view halodb.vw_import_qmsdocs_temp_audit (
    audit_seq,
    old_new,
    audit_user,
    audit_timestamp,
    training_id,
    name,
    version,
    process,
    valid_from,
    owner
) as
    select
        audit_seq,
        old_new,
        audit_user,
        audit_timestamp,
        training_id,
        name,
        version,
        process,
        valid_from,
        owner
    from
        halodb.import_qmsdocs_temp_audit src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"1474234e46e211e0d7e3e3386f89a95eede3007d","type":"VIEW","name":"VW_IMPORT_QMSDOCS_TEMP_AUDIT","schemaName":"HALODB","sxml":""}