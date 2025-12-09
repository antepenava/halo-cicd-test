-- liquibase formatted sql
-- changeset HALODB:1764329905088 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_process_master_x_product.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_process_master_x_product.sql:null:4515826bbc30405fe939322752ed6ef2a36be118:create

create or replace force editionable view halodb.vw_gom_process_master_x_product (
    oxp_id,
    gxp_master_id,
    gxp_product_id,
    gxp_revision,
    mah,
    databaseholder,
    joint_escalation,
    ccsi_in_place,
    countries,
    blinding_status,
    product_type,
    study_arm,
    last_modified_date,
    entity_id
) as
    select
        src.oxp_id,
        src.gxp_master_id,
        src.gxp_product_id,
        src.gxp_revision,
        src.mah,
        src.databaseholder,
        src.joint_escalation,
        src.ccsi_in_place,
        src.countries,
        src.blinding_status,
        src.product_type,
        src.study_arm,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_process_master_x_product src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

