create or replace force editionable view halodb.vw_sales_mart_dataqueryrun_dec_ll (
    product_id,
    receipt_date,
    source,
    region,
    country,
    product,
    formulation,
    strength,
    pcs,
    treatments,
    treatment_cycles,
    patients,
    doses,
    number_of_devices_on_market,
    cretaed_date,
    updated_date,
    created_by,
    updated_by,
    entity_id
) as
    select
        product_id,
        receipt_date,
        source,
        region,
        country,
        product,
        formulation,
        strength,
        pcs,
        treatments,
        treatment_cycles,
        patients,
        doses,
        number_of_devices_on_market,
        cretaed_date,
        updated_date,
        created_by,
        updated_by,
        entity_id
    from
        halodb.sales_mart_dataqueryrun_dec_ll src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"7b5c62b9b367ad27e028b03e49cd1eda1b542adb","type":"VIEW","name":"VW_SALES_MART_DATAQUERYRUN_DEC_LL","schemaName":"HALODB","sxml":""}