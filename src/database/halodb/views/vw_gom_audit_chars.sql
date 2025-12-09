create or replace force editionable view halodb.vw_gom_audit_chars (
    gom_audit_chars_id,
    field_label,
    field_value,
    update_user,
    record_version,
    process_record_id,
    update_time,
    audit_value_old,
    entity_id
) as
    select
        src.gom_audit_chars_id,
        src.field_label,
        src.field_value,
        src.update_user,
        src.record_version,
        src.process_record_id,
        src.update_time,
        src.audit_value_old,
        src.entity_id
    from
        halodb.gom_audit_chars src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"24bad59c932816ce3c40702f65133fe43e1661ef","type":"VIEW","name":"VW_GOM_AUDIT_CHARS","schemaName":"HALODB","sxml":""}