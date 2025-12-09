-- liquibase formatted sql
-- changeset HALODB:1764329905225 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_process_master_x_product_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_process_master_x_product_temp_audit.sql:null:d6430908382ea73225ef416091d4ae687d9bdd3e:create

create or replace force editionable view halodb.vw_gom_process_master_x_product_temp_audit (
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
    entity_id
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
        src.entity_id
    from
        halodb.gom_process_master_x_product_temp_audit src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

