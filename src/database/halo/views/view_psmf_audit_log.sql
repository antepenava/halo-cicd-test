create or replace force editionable view halo.view_psmf_audit_log (
    field_label,
    new_value,
    previous_value,
    record_version,
    update_time,
    update_user,
    process_record_id,
    gom_audit_blob_id,
    blob_size,
    master_title,
    current_master_id,
    wf_name
) as
    select
        vf.field_label,
        vf.new_value,
        vf.previous_value,
        vf.record_version,
        vf.update_time,
        vf.update_user,
        vf.process_record_id,
        vf.gom_audit_blob_id,
        vf.blob_size,
        vf.master_title,
        vf.current_master_id,
        vm.wf_name
    from
        view_audit_log_full     vf
        left join view_gom_process_master vm on vm.master_id = vf.process_record_id;


-- sqlcl_snapshot {"hash":"72b4bcc76cdcf7acc4bcd38026c140d2c19b3e11","type":"VIEW","name":"VIEW_PSMF_AUDIT_LOG","schemaName":"HALO","sxml":""}