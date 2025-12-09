-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329977399 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mart_dataquery_dec_device_frequencies.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mart_dataquery_dec_device_frequencies.sql:null:870c52a97bfa677636d6fb779fb0f74ad523db10:create

create or replace force editionable view interface_datamart.vw_mart_dataquery_dec_device_frequencies (
    alert_id,
    product_id,
    run_master_id,
    data_slice_seq_no,
    eb05,
    problem_code,
    product_additional_monitoring,
    product_code,
    product_name,
    prr,
    run_revision,
    source,
    source_rowid
) as
    select
        src.alert_id,
        src.product_id,
        src.run_master_id,
        src.data_slice_seq_no,
        src.eb05,
        src.problem_code,
        src.product_additional_monitoring,
        src.product_code,
        src.product_name,
        src.prr,
        src.run_revision,
        src.source,
        src.rowid as source_rowid
    from
        halodb.vw_mart_dataquery_dec_device_frequencies src;

