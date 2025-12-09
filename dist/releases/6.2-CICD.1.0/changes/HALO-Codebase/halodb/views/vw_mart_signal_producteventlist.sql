-- liquibase formatted sql
-- changeset HALODB:1764329922413 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mart_signal_producteventlist.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mart_signal_producteventlist.sql:null:81ccaa83a7dfdc1741e8ed085da017a0a5b9bc6d:create

create or replace force editionable view halodb.vw_mart_signal_producteventlist (
    product_code,
    product_name,
    event_llt,
    prr_p0,
    "PRR_P-1",
    "PRR_P-2",
    "PRR_P-3",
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
    event_soc,
    source,
    sadrs_p0,
    "SADRS_P-1",
    "SADRS_P-2",
    "SADRS_P-3",
    p0_definition,
    "P-1_DEFINITION",
    "P-2_DEFINITION",
    "P-3_DEFINITION"
) as
    select
        src.product_code,
        src.product_name,
        src.event_llt,
        src.prr_p0,
        src."PRR_P-1",
        src."PRR_P-2",
        src."PRR_P-3",
        src.adrs_p0,
        src."ADRS_P-1",
        src."ADRS_P-2",
        src."ADRS_P-3",
        src.product_generic_name,
        src.sdr_3,
        src.sdr_5,
        src.adrs_total,
        src.sdrs_total,
        src.primary_signal_detection,
        src.last_signal_detection_run,
        src.atc_code,
        src.active_ingredient,
        src.active_ingredient_id,
        src.product_id,
        src.event_soc,
        src.source,
        src.sadrs_p0,
        src."SADRS_P-1",
        src."SADRS_P-2",
        src."SADRS_P-3",
        src.p0_definition,
        src."P-1_DEFINITION",
        src."P-2_DEFINITION",
        src."P-3_DEFINITION"
    from
        halodb.mart_signal_producteventlist src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

