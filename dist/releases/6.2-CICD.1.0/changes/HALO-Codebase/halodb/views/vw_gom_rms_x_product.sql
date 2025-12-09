-- liquibase formatted sql
-- changeset HALODB:1764329906279 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_rms_x_product.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_rms_x_product.sql:null:b838aef39ae1b5793124be65f2885bd2f06c14a0:create

create or replace force editionable view halodb.vw_gom_rms_x_product (
    rxp_id,
    rxp_rmsid,
    rxp_productid,
    rxp_productdesc,
    rms_revision,
    last_modified_date,
    entity_id
) as
    select
        src.rxp_id,
        src.rxp_rmsid,
        src.rxp_productid,
        src.rxp_productdesc,
        src.rms_revision,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_rms_x_product src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

