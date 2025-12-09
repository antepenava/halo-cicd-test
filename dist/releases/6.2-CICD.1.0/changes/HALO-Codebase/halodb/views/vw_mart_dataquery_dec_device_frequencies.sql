-- liquibase formatted sql
-- changeset HALODB:1764329921642 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mart_dataquery_dec_device_frequencies.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mart_dataquery_dec_device_frequencies.sql:null:9685aabb7b493527e988dfaf31a645ed297b87f0:create

create or replace force editionable view halodb.vw_mart_dataquery_dec_device_frequencies (
    product_id,
    product_code,
    product_name,
    product_additional_monitoring,
    prr,
    eb05,
    problem_code,
    source,
    run_master_id,
    run_revision,
    alert_id,
    data_slice_seq_no
) as
    select
        product_id,
        product_code,
        product_name,
        product_additional_monitoring,
        prr,
        eb05,
        problem_code,
        source,
        run_master_id,
        run_revision,
        alert_id,
        data_slice_seq_no
    from
        halodb.mart_dataquery_dec_device_frequencies src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

