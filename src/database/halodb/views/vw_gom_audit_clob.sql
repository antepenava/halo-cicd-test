create or replace force editionable view halodb.vw_gom_audit_clob (
    gom_audit_clob_id,
    field_label,
    field_value,
    update_user,
    record_version,
    process_record_id,
    update_time,
    entity_id
) as
    select
        src.gom_audit_clob_id,
        src.field_label,
        src.field_value,
        src.update_user,
        src.record_version,
        src.process_record_id,
        src.update_time,
        src.entity_id
    from
        halodb.gom_audit_clob src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"d43dddb9b639d8409d8ef95df26bdc077a34c1a5","type":"VIEW","name":"VW_GOM_AUDIT_CLOB","schemaName":"HALODB","sxml":""}