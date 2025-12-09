-- liquibase formatted sql
-- changeset HALODB:1764329922489 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mart_signal_productlist.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mart_signal_productlist.sql:null:51c6c770b9203a08a4f32c5e4687f8b02832b664:create

create or replace force editionable view halodb.vw_mart_signal_productlist (
    product_code,
    product_name,
    prr_high_p0,
    "PRR_HIGH_P-1",
    "PRR_HIGH_P-2",
    "PRR_HIGH_P-3",
    adrs_p0,
    "ADRS_P-1",
    "ADRS_P-2",
    "ADRS_P-3",
    product_generic_name,
    sdr_3,
    sdr_5,
    adrs_total,
    sdrs_total,
    primary_signal_detection,
    last_signal_detection_run,
    atc_code,
    active_ingredient,
    active_ingredient_id,
    product_id,
    product_additional_monitoring,
    source
) as
    select
        product_code,
        product_name,
        prr_high_p0,
        "PRR_HIGH_P-1",
        "PRR_HIGH_P-2",
        "PRR_HIGH_P-3",
        adrs_p0,
        "ADRS_P-1",
        "ADRS_P-2",
        "ADRS_P-3",
        product_generic_name,
        sdr_3,
        sdr_5,
        adrs_total,
        sdrs_total,
        primary_signal_detection,
        last_signal_detection_run,
        atc_code,
        active_ingredient,
        active_ingredient_id,
        product_id,
        product_additional_monitoring,
        source
    from
        halodb.mart_signal_productlist src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

