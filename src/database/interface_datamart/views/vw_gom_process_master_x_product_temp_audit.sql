create or replace force editionable view interface_datamart.vw_gom_process_master_x_product_temp_audit (
    gom_process_master_x_product_temp_audit_id,
    gxp_master_id,
    gxp_product_id,
    gxp_revision,
    mah,
    databaseholder,
    joint_escalation,
    ccsi_in_place,
    countries,
    audit_seq,
    old_new,
    audit_user,
    audit_timestamp,
    blinding_status,
    product_type,
    study_arm,
    source_rowid
) as
    select
        src.gom_process_master_x_product_temp_audit_id,
        src.gxp_master_id,
        src.gxp_product_id,
        src.gxp_revision,
        src.mah,
        src.databaseholder,
        src.joint_escalation,
        src.ccsi_in_place,
        src.countries,
        src.audit_seq,
        src.old_new,
        src.audit_user,
        src.audit_timestamp,
        src.blinding_status,
        src.product_type,
        src.study_arm,
        src.rowid as source_rowid
    from
        halodb.vw_gom_process_master_x_product_temp_audit src;


-- sqlcl_snapshot {"hash":"8f89df31025da82687304e11bb02925225f2e2cb","type":"VIEW","name":"VW_GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT","schemaName":"INTERFACE_DATAMART","sxml":""}