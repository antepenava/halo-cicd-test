-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329966076 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_process_master_x_product.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_process_master_x_product.sql:null:81f15bc519c6e4f931c76c70cdf3817870bb1fb6:create

create or replace force editionable view interface_datamart.vw_gom_process_master_x_product (
    gom_process_master_x_product_id,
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
    source_rowid
) as
    select
        src.oxp_id as gom_process_master_x_product_id,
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
        src.rowid  as source_rowid
    from
        halodb.vw_gom_process_master_x_product src;

