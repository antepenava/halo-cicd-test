-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329967097 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_rms_x_product.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_rms_x_product.sql:null:b9f4a47b2ccf309ab2d01dea42a676b6554ff134:create

create or replace force editionable view interface_datamart.vw_gom_rms_x_product (
    gom_rms_x_product_id,
    rxp_rmsid,
    rxp_productid,
    rxp_productdesc,
    rms_revision,
    last_modified_date,
    source_rowid
) as
    select
        src.rxp_id as gom_rms_x_product_id,
        src.rxp_rmsid,
        src.rxp_productid,
        src.rxp_productdesc,
        src.rms_revision,
        src.last_modified_date,
        src.rowid  as source_rowid
    from
        halodb.vw_gom_rms_x_product src;

