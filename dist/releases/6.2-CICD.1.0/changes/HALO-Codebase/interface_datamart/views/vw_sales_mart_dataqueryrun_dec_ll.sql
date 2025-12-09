-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329994219 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_sales_mart_dataqueryrun_dec_ll.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_sales_mart_dataqueryrun_dec_ll.sql:null:ed0536f6e2cc058083cda65e1564d3de5757e26a:create

create or replace force editionable view interface_datamart.vw_sales_mart_dataqueryrun_dec_ll (
    product_id,
    country,
    created_by,
    cretaed_date,
    doses,
    formulation,
    number_of_devices_on_market,
    patients,
    pcs,
    product,
    receipt_date,
    region,
    source,
    strength,
    treatments,
    treatment_cycles,
    updated_by,
    updated_date,
    source_rowid
) as
    select
        src.product_id,
        src.country,
        src.created_by,
        src.cretaed_date,
        src.doses,
        src.formulation,
        src.number_of_devices_on_market,
        src.patients,
        src.pcs,
        src.product,
        src.receipt_date,
        src.region,
        src.source,
        src.strength,
        src.treatments,
        src.treatment_cycles,
        src.updated_by,
        src.updated_date,
        src.rowid as source_rowid
    from
        halodb.vw_sales_mart_dataqueryrun_dec_ll src;

